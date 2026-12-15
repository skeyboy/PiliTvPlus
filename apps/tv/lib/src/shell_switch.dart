library;

import 'dart:async';

import 'package:flutter/foundation.dart';

/// Coalesces rapid sidebar focus moves into a single destination switch.
///
/// Moving focus along the rail used to call `setActiveIndex` for every entry
/// the focus passed while a direction key was held down: each hop initialized
/// a lazy route, rebuilt the tab stack and cleared the backdrop, which read as
/// jitter on TV. [preview] now waits [delay] before switching, so only the
/// entry the user actually stops on is mounted; [activate] (the OK key) still
/// switches immediately.
class SidebarSwitchDebouncer {
  SidebarSwitchDebouncer({
    required this.onSwitch,
    this.delay = const Duration(milliseconds: 110),
  });

  final ValueChanged<int> onSwitch;
  final Duration delay;

  Timer? _timer;
  int? _pending;

  /// Index waiting for the debounce window, if any.
  int? get pendingIndex => _pending;

  /// Requests a switch after the focus has rested on [index] for [delay].
  ///
  /// Repeating the pending index keeps the original timer instead of restarting
  /// it, so holding a key on one entry still switches once the window elapses.
  void preview(int index) {
    if (_pending == index && _timer != null) return;
    _pending = index;
    _timer?.cancel();
    _timer = Timer(delay, () {
      final int? target = _pending;
      _timer = null;
      _pending = null;
      if (target != null) onSwitch(target);
    });
  }

  /// Switches to [index] now, discarding any pending preview.
  void activate(int index) {
    cancel();
    onSwitch(index);
  }

  /// Drops a pending preview, e.g. when focus moves onto a non-tab entry.
  void cancel() {
    _timer?.cancel();
    _timer = null;
    _pending = null;
  }

  void dispose() => cancel();
}
