import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'release_info.dart';
import 'update_platform.dart';
import 'update_repository.dart';
import 'version.dart';

/// Where the update flow currently stands.
enum UpdatePhase {
  idle,
  checking,
  available,
  upToDate,
  downloading,
  downloaded,
  needPermission,
  error,
}

/// Immutable snapshot consumed by [UpdateDialog] and the app shell.
class UpdateState {
  const UpdateState({
    this.phase = UpdatePhase.idle,
    this.release,
    this.apk,
    this.progress = 0,
    this.received = 0,
    this.total = 0,
    this.apkPath,
    this.message,
  });

  final UpdatePhase phase;
  final TvRelease? release;

  /// Asset matching this device's ABI; `null` when the release has no
  /// installable package for it.
  final TvApkAsset? apk;
  final int progress;
  final int received;
  final int total;
  final String? apkPath;
  final String? message;

  UpdateState copyWith({
    UpdatePhase? phase,
    TvRelease? release,
    TvApkAsset? apk,
    int? progress,
    int? received,
    int? total,
    String? apkPath,
    String? message,
    bool clearRelease = false,
    bool clearApk = false,
    bool clearApkPath = false,
    bool clearMessage = false,
  }) => UpdateState(
    phase: phase ?? this.phase,
    release: clearRelease ? null : (release ?? this.release),
    apk: clearApk ? null : (apk ?? this.apk),
    progress: progress ?? this.progress,
    received: received ?? this.received,
    total: total ?? this.total,
    apkPath: clearApkPath ? null : (apkPath ?? this.apkPath),
    message: clearMessage ? null : (message ?? this.message),
  );
}

final updateRepositoryProvider = Provider<UpdateRepository>(
  (Ref ref) => UpdateRepository(),
);

/// One controller for the whole app run: `keepAlive` prevents the download
/// from being cancelled when the dialog or shell rebuilds.
final updateControllerProvider =
    NotifierProvider<UpdateController, UpdateState>(UpdateController.new);

class UpdateController extends Notifier<UpdateState> {
  static const String _lastCheckKey = 'pili_tv_update_last_check_ms';
  static const String _skippedVersionsKey = 'pili_tv_update_skipped_versions';
  static const Duration _autoCheckInterval = Duration(hours: 6);

  /// Give the home feed a head start before the updater reaches the network.
  ///
  /// The shell fires this check from `initState` on every launch. On a slow TV
  /// link, two requests leaving together make both the first screen of cards
  /// and the release check slower; a short, non-blocking delay keeps startup
  /// focused on content. The check is throttled to six hours, so the wait is
  /// paid at most once per window.
  static const Duration _startupCheckDelay = Duration(seconds: 3);

  CancelToken? _cancelToken;
  bool _busy = false;

  @override
  UpdateState build() {
    ref.onDispose(() => _cancelToken?.cancel());
    return const UpdateState();
  }

  /// Startup check, throttled to one request every six hours.
  ///
  /// Called on every launch but silent on failure: an offline TV should start
  /// exactly as it did before this feature existed.
  Future<void> checkOnStartup() async {
    await Future<void>.delayed(_startupCheckDelay);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final int last = prefs.getInt(_lastCheckKey) ?? 0;
    final int now = DateTime.now().millisecondsSinceEpoch;
    if (now - last < _autoCheckInterval.inMilliseconds) return;
    await prefs.setInt(_lastCheckKey, now);
    await check(manual: false);
  }

  /// Checks GitHub Releases and publishes the result into [state].
  Future<void> check({bool manual = true}) async {
    if (_busy) return;
    _busy = true;
    if (manual) {
      state = state.copyWith(
        phase: UpdatePhase.checking,
        clearMessage: true,
      );
    }
    try {
      final TvRelease? release = await ref.read(updateRepositoryProvider).latestRelease();
      if (release == null) {
        if (manual && ref.mounted) {
          state = state.copyWith(
            phase: UpdatePhase.error,
            message: '检查更新失败',
          );
        }
        return;
      }

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final List<String> skipped =
          prefs.getStringList(_skippedVersionsKey) ?? const <String>[];
      final bool isSkipped = skipped.contains(release.version);
      final String current = await _currentVersion();

      if (!ref.mounted) return;
      if (isSkipped || !AppVersion.isNewer(release.version, current)) {
        state = UpdateState(phase: UpdatePhase.upToDate, release: release);
        return;
      }

      // Split builds: pick the asset that matches this TV, never the first
      // APK in the release (a 32-bit box cannot install arm64-v8a).
      final String? abi = await UpdatePlatform.deviceAbi();
      if (!ref.mounted) return;
      state = UpdateState(
        phase: UpdatePhase.available,
        release: release,
        apk: release.apkForAbi(abi),
      );
    } finally {
      _busy = false;
    }
  }

  /// Downloads the ABI-matched APK into an app-private directory.
  Future<void> download() async {
    final TvRelease? release = state.release;
    final TvApkAsset? apk = state.apk;
    if (release == null || apk == null || _busy) return;
    _busy = true;
    state = state.copyWith(
      phase: UpdatePhase.downloading,
      progress: 0,
      received: 0,
      total: 0,
      clearMessage: true,
      clearApkPath: true,
    );

    final CancelToken token = CancelToken();
    _cancelToken = token;
    try {
      final String directory =
          (await getApplicationSupportDirectory()).path;
      final String path = await ref.read(updateRepositoryProvider).downloadApk(
        release: release,
        apk: apk,
        directory: directory,
        cancelToken: token,
        onProgress: (int received, int total) {
          if (!ref.mounted || token.isCancelled) return;
          final int percent = total > 0
              ? (received * 100 / total).round().clamp(0, 100)
              : 0;
          state = state.copyWith(
            progress: percent,
            received: received,
            total: total,
          );
        },
      );
      if (!ref.mounted) return;
      state = state.copyWith(
        phase: UpdatePhase.downloaded,
        apkPath: path,
        progress: 100,
      );
    } on DioException catch (error) {
      if (!ref.mounted) return;
      if (CancelToken.isCancel(error)) {
        state = state.copyWith(phase: UpdatePhase.available);
        return;
      }
      state = state.copyWith(
        phase: UpdatePhase.error,
        message: '${error.message ?? 'download failed'}',
      );
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(phase: UpdatePhase.error, message: '$error');
    } finally {
      _cancelToken = null;
      _busy = false;
    }
  }

  void cancelDownload() {
    _cancelToken?.cancel('cancelled by user');
  }

  /// Hands the APK to the system installer.
  ///
  /// Android 8+ requires the "install unknown apps" switch; it cannot be
  /// requested from a runtime prompt, so the UI sends the user to settings
  /// and resumes here after they come back.
  Future<void> install() async {
    final String? path = state.apkPath;
    if (path == null || _busy) return;

    if (!await UpdatePlatform.canInstallApk()) {
      if (!ref.mounted) return;
      state = state.copyWith(phase: UpdatePhase.needPermission);
      return;
    }

    _busy = true;
    try {
      final OpenResult result = await OpenFilex.open(
        path,
        type: 'application/vnd.android.package-archive',
      );
      if (!ref.mounted) return;
      if (result.type != ResultType.done) {
        state = state.copyWith(
          phase: UpdatePhase.error,
          message: result.message,
        );
      }
    } finally {
      _busy = false;
    }
  }

  Future<void> openInstallSettings() async {
    final bool opened = await UpdatePlatform.openInstallSettings();
    if (!opened && ref.mounted) {
      state = state.copyWith(message: '未能打开系统设置');
    }
  }

  /// Remembers this version so the automatic check stays quiet about it.
  Future<void> skipCurrent() async {
    final String? version = state.release?.version;
    if (version == null) return;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> skipped =
        prefs.getStringList(_skippedVersionsKey) ?? const <String>[];
    if (!skipped.contains(version)) {
      await prefs.setStringList(_skippedVersionsKey, <String>[...skipped, version]);
    }
    if (ref.mounted) {
      state = const UpdateState(phase: UpdatePhase.upToDate);
    }
  }

  /// Dismisses the prompt without skipping the version.
  void dismiss() {
    if (ref.mounted) state = const UpdateState();
  }

  Future<String> _currentVersion() async {
    try {
      final PackageInfo info = await PackageInfo.fromPlatform();
      return info.version.trim().isEmpty ? '0.0.0' : info.version.trim();
    } catch (_) {
      return '0.0.0';
    }
  }
}
