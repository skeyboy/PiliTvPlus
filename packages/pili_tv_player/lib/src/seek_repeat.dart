import 'dart:async';

import 'package:flutter/foundation.dart';

/// Owns the delayed, rate-limited repeat used by the TV left/right long press.
///
/// A short press never invokes [onSeek]: the first callback happens only after
/// [delay], then repeats every [interval] until [cancel] is called.
class TvSeekRepeat {
  TvSeekRepeat({
    required this.onSeek,
    this.delay = const Duration(milliseconds: 450),
    this.interval = const Duration(milliseconds: 300),
  });

  final ValueChanged<bool> onSeek;
  final Duration delay;
  final Duration interval;

  Timer? _timer;
  bool? _forward;

  /// Whether a hold gesture is armed (waiting for [delay]) or repeating.
  /// Key-up uses this to know whether it needs to cancel a seek in progress.
  bool get isActive => _forward != null;

  void start(bool forward) {
    cancel();
    _forward = forward;
    _timer = Timer(delay, _tick);
  }

  void _tick() {
    final bool? forward = _forward;
    if (forward == null) return;
    onSeek(forward);
    // A seek callback may cancel or replace the gesture (overlay opened, the
    // player left fullscreen, or playback stopped). Never arm a stale tick.
    if (_forward != forward) return;
    _timer = Timer(interval, _tick);
  }

  void cancel() {
    _timer?.cancel();
    _timer = null;
    _forward = null;
  }
}
