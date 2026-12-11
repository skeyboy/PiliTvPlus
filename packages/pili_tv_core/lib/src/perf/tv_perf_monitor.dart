library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// Frame-budget watchdog for debug and profile builds.
///
/// Android TV is where frame cost is least forgiving and least visible: a
/// slow panel plus a weak GPU turns a 4 ms overrun into a dropped D-pad press.
/// This reports, once per window, how many frames missed the budget and the
/// worst build / raster time in the window — enough to compare two builds
/// without attaching a full DevTools session to a TV in a living room.
///
/// Release builds compile this away: [start] returns immediately, so no
/// timings callback and no timer are installed.
abstract final class TvPerfMonitor {
  /// A frame slower than this counts as dropped on a 60 Hz panel (16.7 ms
  /// budget plus slack).
  static const int _defaultSlowFrameMs = 24;

  static bool _started = false;
  static Timer? _flushTimer;

  static int _frames = 0;
  static int _slowFrames = 0;
  static Duration _worstBuild = Duration.zero;
  static Duration _worstRaster = Duration.zero;

  /// Begins collecting frame timings. No-op in release or on a second call.
  static void start({
    Duration window = const Duration(seconds: 5),
    int slowFrameMs = _defaultSlowFrameMs,
  }) {
    if (_started || kReleaseMode) return;
    _started = true;

    SchedulerBinding.instance.addTimingsCallback(
      (List<FrameTiming> timings) {
        for (final FrameTiming timing in timings) {
          _frames++;
          if (timing.totalSpan.inMilliseconds >= slowFrameMs) _slowFrames++;
          if (timing.buildDuration > _worstBuild) {
            _worstBuild = timing.buildDuration;
          }
          if (timing.rasterDuration > _worstRaster) {
            _worstRaster = timing.rasterDuration;
          }
        }
      },
    );

    _flushTimer = Timer.periodic(window, (_) => _flush(window));
  }

  /// Stops collecting; used by tests and by hosts that want a quiet console.
  static void stop() {
    _flushTimer?.cancel();
    _flushTimer = null;
    _started = false;
    _reset();
  }

  static void _flush(Duration window) {
    if (_frames == 0) return;
    final double ratio = _slowFrames / _frames * 100;
    debugPrint(
      '[perf] ${window.inSeconds}s frames=$_frames '
      'slow=$_slowFrames (${ratio.toStringAsFixed(1)}%) '
      'build=${_ms(_worstBuild)}ms raster=${_ms(_worstRaster)}ms',
    );
    _reset();
  }

  static void _reset() {
    _frames = 0;
    _slowFrames = 0;
    _worstBuild = Duration.zero;
    _worstRaster = Duration.zero;
  }

  static String _ms(Duration value) =>
      value.inMicroseconds == 0 ? '0.0' : (value.inMicroseconds / 1000).toStringAsFixed(1);
}
