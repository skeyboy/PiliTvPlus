import 'package:flutter/material.dart';

import 'back_scope.dart';

/// Single owner for Android system Back and TV keyboard / gamepad Back.
///
/// Place this above `MaterialApp` so its `WidgetsBindingObserver` runs before
/// the framework's root-route fallback. A focused [TvBackScope] gets first
/// refusal; otherwise the nearest poppable Navigator is asked to `maybePop`.
class TvBackDispatcher extends StatefulWidget {
  const TvBackDispatcher({required this.child, this.onExitRequest, super.key});

  final Widget child;

  /// Called when Back reaches the root: no [TvBackScope] consumed it and no
  /// Navigator can be popped. The host decides whether to confirm and exit;
  /// leaving this null preserves the old behaviour of swallowing root Back.
  ///
  /// Deliberately a [VoidCallback] rather than a `Future`: an exit confirmation
  /// stays open until the viewer answers, and awaiting it would keep [back]
  /// inside its `_handling` guard so Back could not dismiss the dialog.
  final VoidCallback? onExitRequest;

  /// Dispatch a Back event coming from a key handler.
  static Future<void>? dispatch(BuildContext context) =>
      context.findAncestorStateOfType<_TvBackDispatcherState>()?.back();

  @override
  State<TvBackDispatcher> createState() => _TvBackDispatcherState();
}

class _TvBackDispatcherState extends State<TvBackDispatcher>
    with WidgetsBindingObserver {
  bool _handling = false;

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
      if (TvBackScope.consume(scopeContext)) return;

      final target =
          _poppableNavigatorFrom(scopeContext) ?? _poppableNavigatorBelow(root);
      if (target != null) {
        await target.maybePop();
        return;
      }
      widget.onExitRequest?.call();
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
    await back();
    // Root Back is consumed; a TV app must never fall back to SystemNavigator.
    return true;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
