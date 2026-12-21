import 'package:flutter/material.dart';

import 'back_scope.dart';

/// Single owner for Android system Back and TV keyboard / gamepad Back.
///
/// Place this above `MaterialApp` so its `WidgetsBindingObserver` runs before
/// the framework's root-route fallback. A focused [TvBackScope] gets first
/// refusal; otherwise the nearest poppable Navigator is asked to `maybePop`.
///
/// A root exit is only offered after two Back presses inside
/// [doubleBackWindow], so a single stray press on the home page never opens
/// the exit confirmation. Scoped Back (moving focus back to the feed rail)
/// counts as the first press; a Navigator pop resets the sequence.
class TvBackDispatcher extends StatefulWidget {
  const TvBackDispatcher({
    required this.child,
    this.onExitRequest,
    this.onFirstBack,
    this.doubleBackWindow = const Duration(seconds: 2),
    super.key,
  });

  final Widget child;

  /// Called when Back reaches the root twice in [doubleBackWindow]: no
  /// [TvBackScope] consumed it and no Navigator can be popped. The host decides
  /// whether to confirm and exit; leaving this null preserves the old behaviour
  /// of swallowing root Back.
  ///
  /// Deliberately a [VoidCallback] rather than a `Future`: an exit confirmation
  /// stays open until the viewer answers, and awaiting it would keep [back]
  /// inside its `_handling` guard so Back could not dismiss the dialog.
  final VoidCallback? onExitRequest;

  /// Called on the first root Back that is swallowed. Hosts can show a light
  /// hint ("press Back again to exit") so the key does not feel ignored.
  final VoidCallback? onFirstBack;

  /// Maximum gap between two Back presses for them to count as a double Back.
  ///
  /// A nested [TvBackScope] that consumes Back also counts as the first press,
  /// so "focus back to the feed rail, then Back again" exits as expected.
  final Duration doubleBackWindow;

  /// Dispatch a Back event coming from a key handler.
  static Future<void>? dispatch(BuildContext context) {
    final state = context.findAncestorStateOfType<_TvBackDispatcherState>();
    state?._noteKeyDispatch();
    return state?.back();
  }

  @override
  State<TvBackDispatcher> createState() => _TvBackDispatcherState();
}

class _TvBackDispatcherState extends State<TvBackDispatcher>
    with WidgetsBindingObserver {
  bool _handling = false;

  /// Timestamp of the most recent Back that did not leave the root.
  ///
  /// Scoped Back (e.g. the home feed rail taking focus back) counts too: from
  /// the viewer's point of view that is still one step of "press Back twice".
  DateTime? _lastBackAt;

  /// Last Back delivered through the key handler.
  ///
  /// On Android a physical Back can arrive twice: once as a key event and once
  /// as `didPopRoute`. Without deduping, one press would count as two and open
  /// the exit dialog immediately.
  DateTime? _lastKeyDispatchAt;

  static const Duration _keyDedupeWindow = Duration(milliseconds: 150);

  void _noteKeyDispatch() => _lastKeyDispatchAt = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  NavigatorState? _poppableNavigatorFrom(BuildContext from) {
    NavigatorState? found;
    from.visitAncestorElements((element) {
      final state = element is StatefulElement ? element.state : null;
      if (state is NavigatorState && state.canPop()) {
        found = state;
        return false;
      }
      return true;
    });
    return found;
  }

  NavigatorState? _poppableNavigatorBelow(Element root) {
    NavigatorState? found;
    void visit(Element element) {
      if (found != null) return;
      final state = element is StatefulElement ? element.state : null;
      if (state is NavigatorState && state.canPop()) {
        found = state;
        return;
      }
      element.visitChildElements(visit);
    }

    visit(root);
    return found;
  }

  Future<void> back() async {
    if (_handling || !mounted) return;
    _handling = true;
    final root = context as Element;
    try {
      final focusContext = FocusManager.instance.primaryFocus?.context;
      final scopeContext = focusContext ?? root;
      if (TvBackScope.consume(scopeContext)) {
        _lastBackAt = DateTime.now();
        return;
      }

      final target =
          _poppableNavigatorFrom(scopeContext) ?? _poppableNavigatorBelow(root);
      if (target != null) {
        // A real page pop is navigation, not an exit attempt. It breaks the
        // double-Back sequence so returning from a detail page cannot make the
        // next Back on the home page exit immediately.
        _lastBackAt = null;
        await target.maybePop();
        return;
      }

      final DateTime now = DateTime.now();
      final DateTime? previous = _lastBackAt;
      if (previous != null &&
          now.difference(previous) <= widget.doubleBackWindow) {
        _lastBackAt = null;
        widget.onExitRequest?.call();
      } else {
        _lastBackAt = now;
        widget.onFirstBack?.call();
      }
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'pili_tv_focus',
          context: ErrorDescription('while handling a TV Back event'),
        ),
      );
    } finally {
      _handling = false;
    }
  }

  @override
  Future<bool> didPopRoute() async {
    // The key handler already handled this physical press. Android still sends
    // the system fallback; treating it as a second press would open the exit
    // dialog on the very first Back.
    final DateTime? lastKey = _lastKeyDispatchAt;
    if (lastKey == null ||
        DateTime.now().difference(lastKey) > _keyDedupeWindow) {
      await back();
    }
    // Root Back is consumed; a TV app must never fall back to SystemNavigator.
    return true;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
