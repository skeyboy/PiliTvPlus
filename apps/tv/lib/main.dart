import 'package:flutter/foundation.dart' show debugPrint, kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_platform/pili_tv_platform.dart';

import 'app.dart';

Future<void> main() async {
  final int startedAt = DateTime.now().millisecondsSinceEpoch;
  WidgetsFlutterBinding.ensureInitialized();

  // slang: device locale with typed fallback to English.
  LocaleSettings.useDeviceLocale();

  // NOTE: media_kit bootstrap is deliberately NOT done here any more.
  // `MediaKit.ensureInitialized()` synchronously dlopens ~11 MB of native
  // libraries (libmpv/libavcodec/libmediakitandroidhelper) and busy-waits for
  // the JavaVM. On a 32-bit TV box that is the single most expensive step of a
  // cold launch, and it used to run before `runApp` on *every* start — even
  // when the user never opens a video. It now lives at the only `Player`
  // construction site (TvPlaybackController), where it is paid exactly once
  // and only when playback is actually requested.

  // Two independent, sub-millisecond start-up steps, run together:
  //
  // * The device probe has to land *before* the first cover is requested —
  //   it sets the global ImageCache budget, and shrinking it later would mean
  //   evicting images that were just decoded. It is bounded by its own
  //   timeout, so a host that never answers cannot hold the first frame.
  // * get_it + injectable registration: Dio, Retrofit client, repositories.
  await Future.wait<void>(<Future<void>>[
    TvPlatform.initialize(),
    configureDataDependencies(),
  ]);

  // Restore the persisted account before the first frame. authSessionProvider
  // is lazy and may not be watched until the user opens Mine, so waiting for a
  // widget to read it would leave the startup feed and every detail request
  // without the signed-in Cookie. This is local-only (SharedPreferences) and
  // never blocks on the network; the profile refresh still happens lazily in
  // AuthSessionNotifier.
  await getIt<AuthRepository>().restoreLocal();

  if (!kReleaseMode) {
    debugPrint(
      '[startup] deps ready in '
      '${DateTime.now().millisecondsSinceEpoch - startedAt}ms',
    );
  }

  // Frame-budget logging for debug/profile only; a no-op in release.
  if (!kReleaseMode) TvPerfMonitor.start();

  runApp(
    TranslationProvider(
      child: const ProviderScope(child: PiliTvApp()),
    ),
  );

  // First-frame milestone so a TV with no DevTools attached can still report
  // time-to-first-frame over logcat. Compiled away in release.
  if (!kReleaseMode) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      debugPrint(
        '[startup] first frame in '
        '${DateTime.now().millisecondsSinceEpoch - startedAt}ms',
      );
    });
  }
}
