library;

import 'package:flutter/widgets.dart';

/// Publishes the cover that should tint the whole screen.
///
/// Pages call [show] whenever the focused tile changes; the shell listens and
/// paints one full-screen [TvFocusBackdrop] behind both the sidebar and the
/// content pane.
class TvBackdropController extends ChangeNotifier {
  String? get coverUrl => _coverUrl;
  String? _coverUrl;

  /// Shows [url], or clears the backdrop when it is null.
  void show(String? url) {
    if (url == _coverUrl) return;
    _coverUrl = url;
    notifyListeners();
  }
}

/// Exposes a [TvBackdropController] to the pages below the shell.
class TvBackdropScope extends InheritedWidget {
  const TvBackdropScope({
    required this.controller,
    required super.child,
    super.key,
  });

  final TvBackdropController controller;

  /// Reads the controller without registering a build dependency; call it from
  /// focus callbacks, not from `build`.
  static TvBackdropController? maybeOf(BuildContext context) => context
      .getInheritedWidgetOfExactType<TvBackdropScope>()
      ?.controller;

  @override
  bool updateShouldNotify(TvBackdropScope oldWidget) =>
      controller != oldWidget.controller;
}
