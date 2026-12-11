import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_platform/pili_tv_platform.dart';
import 'package:pili_tv_player/pili_tv_player.dart' show ensureTvPlayerInitialized;

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // slang: device locale with typed fallback to English.
  LocaleSettings.useDeviceLocale();

  // libmpv has to be up before the first `Player` is constructed. It is a
  // synchronous, idempotent no-op after the first call, so it costs nothing to
  // do it here instead of racing the detail page.
  ensureTvPlayerInitialized();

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

  // Frame-budget logging for debug/profile only; a no-op in release.
  if (!kReleaseMode) TvPerfMonitor.start();

  runApp(
    TranslationProvider(
      child: const ProviderScope(child: PiliTvApp()),
    ),
  );
}
