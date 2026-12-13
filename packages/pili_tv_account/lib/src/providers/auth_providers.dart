import 'dart:async';

import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

/// Account session shown by the "Mine" header.
///
/// Backed by [getIt]<[AuthRepository]> so every package sees the same cookies
/// and identity; the notifier only mirrors the repository state.
///
/// `keepAlive` keeps the session alive for the whole app run; signing out is an
/// explicit action, not a side effect of navigating away.
@Riverpod(keepAlive: true)
class AuthSessionNotifier extends _$AuthSessionNotifier {
  @override
  AuthSession build() {
    // Deferred so the first frame is not blocked and so `state` is never
    // assigned during `build`. Runs once: `build` has no watched dependency.
    unawaited(Future.microtask(_restore));
    return getIt<AuthRepository>().session;
  }

  /// Adopts [session]; used by the QR flow once the phone confirms the login.
  void apply(AuthSession session) {
    if (!ref.mounted) return;
    state = session;
  }

  /// Drops the persisted session and falls back to the guest identity.
  Future<void> signOut() async {
    final AuthSession guest = await getIt<AuthRepository>().signOut();
    if (!ref.mounted) return;
    state = guest;
  }

  Future<void> _restore() async {
    try {
      final AuthSession restored = await getIt<AuthRepository>().restore();
      if (!ref.mounted) return;
      state = restored;
    } catch (_) {
      // A failed restore keeps the cached session; the header simply stays
      // as it was instead of flashing the guest state.
    }
  }
}

/// Where the QR sign-in flow currently stands.
enum LoginQrStatus {
  /// The panel is closed and no handshake is held.
  idle,

  /// A handshake is being requested.
  loading,

  /// A QR code is rendered and being polled.
  ready,

  /// The phone scanned the code and has to confirm it.
  scanned,

  /// The handshake expired; a new QR code has to be generated.
  expired,

  /// Either the handshake request or an answer failed.
  failed,
}

/// Immutable snapshot of the QR sign-in flow.
class LoginQrState {
  const LoginQrState({this.status = LoginQrStatus.idle, this.qr, this.message});

  final LoginQrStatus status;

  /// Handshake currently rendered, `null` while loading or after a failure.
  final LoginQrData? qr;

  /// Optional diagnostic surfaced under the status line.
  final String? message;

  bool get hasQr => qr != null;
}

/// QR sign-in controller: creates the handshake and polls it every 2 seconds.
///
/// `keepAlive` holds the handshake while the panel is open; the timer itself is
/// cancelled on dispose/cancel so a closed panel never keeps polling.
@riverpod
class LoginQrNotifier extends _$LoginQrNotifier {
  /// Bilibili expires an unconfirmed handshake in roughly three minutes, so a
  /// two second tick keeps the confirm latency invisible without flooding.
  static const Duration _pollInterval = Duration(seconds: 2);

  Timer? _timer;

  /// Guards against overlapping polls when the request outlives one tick.
  bool _polling = false;
  int _generation = 0;

  @override
  LoginQrState build() {
    ref.onDispose(_stopTimer);
    return const LoginQrState();
  }

  /// Requests a fresh QR code and starts polling it.
  Future<void> start() async {
    _stopTimer();
    final int generation = ++_generation;
    state = const LoginQrState(status: LoginQrStatus.loading);
    final LoginQrData? qr = await getIt<AuthRepository>().createLoginQr();
    if (!ref.mounted || generation != _generation) return;
    if (qr == null || qr.url.trim().isEmpty || qr.qrcodeKey.trim().isEmpty) {
      state = const LoginQrState(
        status: LoginQrStatus.failed,
        message: '二维码接口未返回可用数据',
      );
      return;
    }
    state = LoginQrState(status: LoginQrStatus.ready, qr: qr);
    _timer = Timer.periodic(_pollInterval, (_) => unawaited(_poll()));
  }

  /// Regenerates the handshake after an expiry or a failure.
  Future<void> refresh() => start();

  /// Stops polling and returns to [LoginQrStatus.idle]; used when the panel
  /// is dismissed before the login completes.
  void cancel() {
    ++_generation;
    _stopTimer();
    if (!ref.mounted) return;
    state = const LoginQrState();
  }

  Future<void> _poll() async {
    final LoginQrState current = state;
    final LoginQrData? qr = current.qr;
    if (_polling || qr == null) return;
    // Nothing to poll once the handshake is settled or already being created.
    if (current.status != LoginQrStatus.ready &&
        current.status != LoginQrStatus.scanned) {
      return;
    }
    _polling = true;
    final int generation = _generation;
    try {
      final LoginPollOutcome outcome = await getIt<AuthRepository>().pollLogin(
        qr.qrcodeKey,
      );
      if (!ref.mounted || generation != _generation) return;
      switch (outcome.status) {
        case LoginPollStatus.success:
          final AuthSession? session = outcome.session;
          _stopTimer();
          if (session != null) {
            ref.read(authSessionProvider.notifier).apply(session);
          }
          // The panel closes by itself once the header sees the session; the
          // notifier simply drops the finished handshake.
          state = const LoginQrState();
        case LoginPollStatus.waiting:
          break;
        case LoginPollStatus.scanned:
          if (state.status != LoginQrStatus.scanned) {
            state = LoginQrState(status: LoginQrStatus.scanned, qr: qr);
          }
        case LoginPollStatus.expired:
          _stopTimer();
          state = LoginQrState(status: LoginQrStatus.expired, qr: qr);
        case LoginPollStatus.failed:
          _stopTimer();
          state = LoginQrState(
            status: LoginQrStatus.failed,
            qr: qr,
            // Repository diagnostics ("poll code=…", "Cookie 被拒绝") are the
            // only way to tell why a confirmed scan ended in a failure.
            message: outcome.reason,
          );
      }
    } finally {
      _polling = false;
    }
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }
}
