import 'package:flutter/widgets.dart';

/// Marks the edge of a focus pane.
///
/// Directional geometry never implicitly leaves a pane through the left side;
/// only an explicit left-edge miss calls [exitLeft]. The right edge works the
/// same way through [exitRight]: on the shell it points back at the sidebar,
/// so the last column of a grid has somewhere to go instead of dead-ending.
class TvPaneBoundary extends InheritedWidget {
  const TvPaneBoundary({
    required this.onExitLeft,
    this.onExitRight,
    required super.child,
    super.key,
  });

  /// Called by [exitLeft]. May be null when the host handles the exit itself.
  final VoidCallback? onExitLeft;

  /// Called by [exitRight].
  ///
  /// Null when the pane fills the screen and its right edge is the edge of the
  /// device; a host that owns a neighbour on the right (the shell's sidebar)
  /// provides it.
  final VoidCallback? onExitRight;

  /// Reads the boundary without registering a build dependency.
  ///
  /// Both exits are invoked from key handlers, not from `build`, and a
  /// dependency taken there would rebuild the grid on every pane change.
  static TvPaneBoundary? maybeOf(BuildContext context) =>
      context.getElementForInheritedWidgetOfExactType<TvPaneBoundary>()?.widget
          as TvPaneBoundary?;

  /// Requests a return to the pane on the left, if one was provided.
  void exitLeft() => onExitLeft?.call();

  /// Requests a return to the owner of the pane's right edge, if any.
  void exitRight() => onExitRight?.call();

  @override
  bool updateShouldNotify(TvPaneBoundary oldWidget) =>
      onExitLeft != oldWidget.onExitLeft ||
      onExitRight != oldWidget.onExitRight;
}
