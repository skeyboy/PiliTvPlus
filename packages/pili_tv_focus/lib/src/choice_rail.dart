import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'focusable.dart';
import 'pane_boundary.dart';

/// Handle that lets the page move focus onto the rail's current selection.
class TvChoiceRailController {
  _TvChoiceRailState? _state;
  bool get isAttached => _state != null;
  void focusSelected() => _state?.focusSelected();
}

/// A horizontally scrolling row of choices that stay mounted.
///
/// Focus selects a label. A left-edge miss returns to the enclosing
/// [TvPaneBoundary]; a right-edge miss hands focus to [trailingFocusNode].
class TvChoiceRail extends StatefulWidget {
  const TvChoiceRail({
    required this.labels,
    required this.selectedIndex,
    this.onChanged,
    this.trailingFocusNode,
    this.controller,
    super.key,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int>? onChanged;
  final FocusNode? trailingFocusNode;
  final TvChoiceRailController? controller;

  @override
  State<TvChoiceRail> createState() => _TvChoiceRailState();
}

class _TvChoiceRailState extends State<TvChoiceRail> {
  final ScrollController _scroll = ScrollController();
  final Map<int, FocusNode> _nodes = <int, FocusNode>{};

  FocusNode _node(int index) => _nodes.putIfAbsent(
    index,
    () => FocusNode(debugLabel: 'TvChoiceRail-$index'),
  );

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
    final index = widget.selectedIndex;
    if (index < 0 || index >= widget.labels.length) return;
    _node(index).requestFocus();
  }

  @override
  void dispose() {
    if (widget.controller?._state == this) {
      widget.controller?._state = null;
    }
    _scroll.dispose();
    for (final node in _nodes.values) {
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
      children: [
        for (var i = 0; i < widget.labels.length; i++)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Focus(
              key: ValueKey<int>(i),
              canRequestFocus: false,
              onKeyEvent: (_, event) {
                if (event is KeyUpEvent) return KeyEventResult.ignored;
                final key = event.logicalKey;
                final delta = key == LogicalKeyboardKey.arrowLeft
                    ? -1
                    : key == LogicalKeyboardKey.arrowRight
                    ? 1
                    : 0;
                if (delta == 0) return KeyEventResult.ignored;
                final next = i + delta;
                if (next < 0) {
                  TvPaneBoundary.maybeOf(context)?.exitLeft();
                  return KeyEventResult.handled;
                }
                if (next >= widget.labels.length) {
                  final trailing = widget.trailingFocusNode;
                  if (trailing != null) {
                    trailing.requestFocus();
                  }
                  return KeyEventResult.handled;
                }
                _node(next).requestFocus();
                return KeyEventResult.handled;
              },
              child: TvFocusable(
                key: ValueKey<int>(i),
                focusNode: _node(i),
                onActivate: () => widget.onChanged?.call(i),
                // Focusing a tag selects it right away: no confirm needed.
                onFocusChanged: (bool focused) {
                  if (focused && widget.selectedIndex != i) {
                    widget.onChanged?.call(i);
                  }
                },
                child: _RailLabel(
                  label: widget.labels[i],
                  selected: widget.selectedIndex == i,
                ),
              ),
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
