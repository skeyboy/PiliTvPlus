import 'package:flutter/widgets.dart';

import 'environment.dart';
import 'navigation.dart';

/// Focus root for a full-screen route that sits *over* the shell.
///
/// [TvEnvironment] gives the app its scope and [TvNavigation] translates the
/// D-pad; the shell builds both once around its content pane. A root route is
/// pushed outside that pair, so it inherits neither: arrow keys fall back to
/// Flutter's scrollable-aware traversal, and — worse — directional geometry is
/// computed against the still-mounted shell underneath, so a downward press
/// from a page's own list can jump onto the page it covers.
///
/// Wrapping a route body in [TvPageRoot] gives that page the same scope and
/// the same arrow/confirm/back handling the shell hands its content.
class TvPageRoot extends StatelessWidget {
  const TvPageRoot({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      TvEnvironment(child: TvNavigation(child: child));
}
