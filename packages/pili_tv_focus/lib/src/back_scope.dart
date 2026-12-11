import 'package:flutter/widgets.dart';

/// A nested control that wants first refusal on a Back event.
///
/// Return `true` from [onBack] when the event was consumed; return `false` to
/// let the enclosing [TvBackDispatcher] fall through to a Navigator pop.
class TvBackScope extends InheritedWidget {
  const TvBackScope({
    required this.onBack,
    required super.child,
    super.key,
  });

  /// Returns `true` when this scope consumed the Back event.
  final bool Function() onBack;

  static TvBackScope? maybeOf(BuildContext context) => context
      .getElementForInheritedWidgetOfExactType<TvBackScope>()
      ?.widget as TvBackScope?;

  /// Convenience for dispatchers: invoke the nearest scope, if any.
  static bool consume(BuildContext context) =>
      maybeOf(context)?.onBack() ?? false;

  @override
  bool updateShouldNotify(TvBackScope oldWidget) => onBack != oldWidget.onBack;
}
