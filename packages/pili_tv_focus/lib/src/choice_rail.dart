import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'focusable.dart';
import 'pane_boundary.dart';
import 'reveal.dart';

/// Handle that lets the page move focus onto the rail's current selection.
class TvChoiceRailController {
  _TvChoiceRailState? _state;
  bool get isAttached => _state != null;
  void focusSelected() => _state?.focusSelected();

  /// Whether the remote currently sits on one of the rail's labels.
  ///
  /// The page reads this to decide what Back means: from the content below,
  /// Back returns the remote to the rail; from the rail itself it has to fall
  /// through to the router.
  bool get hasFocus => _state?._hasFocus ?? false;
}

/// A horizontally scrolling row of choices that stay mounted.
///
/// Focus selects a label when the remote moves *inside* the rail; arriving from
/// outside only parks the rim on the selected label, so returning from a list
/// below never changes the selection.
///
/// A left-edge miss returns to the enclosing [TvPaneBoundary]; a right-edge
/// miss hands focus to [trailingFocusNode]; ArrowDown hands focus to
/// [downFocusNode] (the content the tabs control) instead of relying on
/// geometry, which is unreliable when the target is a full-width list.
class TvChoiceRail extends StatefulWidget {
  const TvChoiceRail({
    required this.labels,
    required this.selectedIndex,
    this.onChanged,
    this.trailingFocusNode,
    this.downFocusNode,
    this.controller,
    super.key,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int>? onChanged;
  final FocusNode? trailingFocusNode;

  /// First focusable item of the pane under the rail. ArrowDown from any label
  /// moves there.
  final FocusNode? downFocusNode;
  final TvChoiceRailController? controller;

  @override
  State<TvChoiceRail> createState() => _TvChoiceRailState();
}

class _TvChoiceRailState extends State<TvChoiceRail> {
  final ScrollController _scroll = ScrollController();
  final Map<int, FocusNode> _nodes = <int, FocusNode>{};
  final Map<int, BuildContext> _contexts = <int, BuildContext>{};

  /// Set only by rail-local ArrowLeft/ArrowRight moves. External focus must
  /// never select a tag just because geometry happened to land on it.
  int? _pendingSelect;

  FocusNode _node(int index) => _nodes.putIfAbsent(
    index,
    () => FocusNode(debugLabel: 'TvChoiceRail-$index'),
  );

  /// Scrolls the chip at [index] into the viewport.
  ///
  /// A region can carry a dozen second-level tabs, so the rail is wider than
  /// the pane: without this the remote would move onto a label that is
  /// clipped at the edge and the selection would be invisible.
  void _reveal(int index) {
    final BuildContext? context = _contexts[index];
    if (context == null || !context.mounted) return;
    // Conditional minimal reveal: labels that already fit stay put while the
    // remote steps between them; only an edge label scrolls into the margin.
    revealInScrollable(
      context,
      duration: const Duration(milliseconds: 140),
    );
  }

  /// True while any label owns the remote.
  bool get _hasFocus => _nodes.values.any((FocusNode node) => node.hasFocus);

  @override
  void initState() {
    super.initState();
    widget.controller?._state = this;
  }

  @override
  void didUpdateWidget(TvChoiceRail oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      if (oldWidget.controller?._state == this) {
        oldWidget.controller?._state = null;
      }
      widget.controller?._state = this;
    }
  }

  void focusSelected() {
    _pendingSelect = null;
    final int index = widget.selectedIndex;
    if (index < 0 || index >= widget.labels.length) return;
    // Gaining focus runs `_reveal` once through onFocusChanged.
    _node(index).requestFocus();
  }

  @override
  void dispose() {
    if (widget.controller?._state == this) {
      widget.controller?._state = null;
    }
    _contexts.clear();
    _scroll.dispose();
    for (final FocusNode node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    controller: _scroll,
    scrollDirection: Axis.horizontal,
    // Space inside the viewport for the focused chip's rim and glow.
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < widget.labels.length; i++)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Builder(
              builder: (BuildContext itemContext) {
                _contexts[i] = itemContext;
                return Focus(
                  key: ValueKey<int>(i),
                  canRequestFocus: false,
                  onKeyEvent: (_, event) {
                    if (event is KeyUpEvent) return KeyEventResult.ignored;
                    final LogicalKeyboardKey key = event.logicalKey;
                    if (key == LogicalKeyboardKey.arrowDown) {
                      final FocusNode? below = widget.downFocusNode;
                      if (below == null) return KeyEventResult.ignored;
                      below.requestFocus();
                      return KeyEventResult.handled;
                    }
                    final int delta = key == LogicalKeyboardKey.arrowLeft
                        ? -1
                        : key == LogicalKeyboardKey.arrowRight
                        ? 1
                        : 0;
                    if (delta == 0) return KeyEventResult.ignored;
                    final int next = i + delta;
                    if (next < 0) {
                      TvPaneBoundary.maybeOf(context)?.exitLeft();
                      return KeyEventResult.handled;
                    }
                    if (next >= widget.labels.length) {
                      final FocusNode? trailing = widget.trailingFocusNode;
                      if (trailing != null) {
                        trailing.requestFocus();
                      }
                      return KeyEventResult.handled;
                    }
                    _pendingSelect = next;
                    // onFocusChanged performs the single reveal for `next`.
                    _node(next).requestFocus();
                    return KeyEventResult.handled;
                  },
                  child: TvFocusable(
                    key: ValueKey<int>(i),
                    focusNode: _node(i),
                    // The rail owns its horizontal reveal (and its own
                    // `_pendingSelect` flow); letting TvFocusable also run a
                    // reveal would start two scroll animations per press.
                    revealOnFocus: false,
                    onActivate: () => widget.onChanged?.call(i),
                    // Rail-local moves select a tag; external focus only moves.
                    onFocusChanged: (bool focused) {
                      if (!focused) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (!mounted) return;
                          final bool onRail = _nodes.values.any(
                            (FocusNode node) => node.hasFocus,
                          );
                          if (!onRail) _pendingSelect = null;
                        });
                        return;
                      }
                      _reveal(i);
                      if (_pendingSelect == i) {
                        _pendingSelect = null;
                        if (widget.selectedIndex != i) {
                          widget.onChanged?.call(i);
                        }
                        return;
                      }
                      // Focus arrived from outside the rail (the list below it,
                      // the pane on the left). It must not change the selection
                      // — and it must not sit on the *other* label either, or
                      // the rim would claim a tab the pane is not showing. Pull
                      // it onto the selected label so the rail always reads as
                      // "you are here".
                      if (widget.selectedIndex != i) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (!mounted || _pendingSelect != null) return;
                          final int selected = widget.selectedIndex;
                          if (selected == i) return;
                          if (_nodes[i]?.hasFocus ?? false) {
                            _node(selected).requestFocus();
                          }
                        });
                      }
                    },
                    child: _RailLabel(
                      label: widget.labels[i],
                      selected: widget.selectedIndex == i,
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    ),
  );
}

/// One tab label: bold + underline when it is the active choice.
class _RailLabel extends StatelessWidget {
  const _RailLabel({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            label,
            style: TextStyle(
              fontSize: 20,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected
                  ? scheme.primary
                  : scheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            height: 3,
            width: selected ? 24 : 0,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}
