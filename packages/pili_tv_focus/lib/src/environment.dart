import 'package:flutter/widgets.dart';

/// Root of a TV focus environment.
///
/// Owns a dedicated [FocusScopeNode], applies reading-order traversal to its
/// subtree, and gives the environment an initial focus after the first frame
/// so a remote always has somewhere to start.
class TvEnvironment extends StatefulWidget {
  const TvEnvironment({required this.child, super.key});

  final Widget child;

  @override
  State<TvEnvironment> createState() => _TvEnvironmentState();
}

class _TvEnvironmentState extends State<TvEnvironment> {
  final FocusScopeNode _scope = FocusScopeNode(debugLabel: 'TvEnvironment');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final focused = _scope.traversalDescendants.any((node) => node.hasFocus);
      if (focused) return;
      for (final node in _scope.traversalDescendants) {
        if (node.canRequestFocus && !node.skipTraversal) {
          node.requestFocus();
          return;
        }
      }
    });
  }

  @override
  void dispose() {
    _scope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FocusScope(
    node: _scope,
    child: FocusTraversalGroup(
      policy: ReadingOrderTraversalPolicy(),
      child: widget.child,
    ),
  );
}
