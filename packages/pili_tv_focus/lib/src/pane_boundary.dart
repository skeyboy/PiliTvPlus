import 'package:flutter/widgets.dart';

/// Marks the edge of a focus pane.
///
/// Directional geometry never implicitly leaves a pane through the left side;
/// only an explicit left-edge miss calls [exitLeft].
class TvPaneBoundary extends InheritedWidget {
  const TvPaneBoundary({
    required this.onExitLeft,
    required super.child,
    super.key,
  });

  /// Called by [exitLeft]. May be null when the host handles the exit itself.
  final VoidCallback? onExitLeft;

  static TvPaneBoundary? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TvPaneBoundary>();

  /// Requests a return to the pane on the left, if one was provided.
  void exitLeft() => onExitLeft?.call();

  @override
  bool updateShouldNotify(TvPaneBoundary oldWidget) =>
      onExitLeft != oldWidget.onExitLeft;
}
