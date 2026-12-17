import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'focusable.dart';
import 'pane_boundary.dart';

/// A focus grid whose stable IDs are item indices.
///
/// A row is a closed band: right moves inside the row only, and a miss on its
/// last column leaves the pane through [onExitRight] (which falls back to the
/// enclosing [TvPaneBoundary]) instead of wrapping into the next row. That is
/// what makes "right, right, right, right again" land back on the sidebar
/// rather than teleporting the remote to a different row. Symmetrically, a
/// left miss on the first column of any row leaves through [onExitLeft] (also
/// falling back to [TvPaneBoundary]), so the sidebar is reachable from every
/// row, not just the first cell.
///
/// Before focusing an off-screen cell the grid scrolls it into view and waits
/// for the frame, so a requested focus is never invisible. Index-keyed nodes
/// survive data swaps; if the focused index disappears, focus moves to the new
/// last cell.
class TvGrid<T> extends StatefulWidget {
  const TvGrid({
    required this.items,
    required this.itemBuilder,
    this.crossAxisCount = 4,
    this.spacing = 20,
    this.childAspectRatio = 1,
    this.focusBounce = true,
    this.focusScale = 1.06,
    this.focusBounceScale = 1.12,
    this.focusBounceDuration = const Duration(milliseconds: 280),
    this.onExitLeft,
    this.onExitRight,
    this.onExitUp,
    this.onItemActivate,
    this.onItemFocused,
    this.trailingFocusNode,
    this.firstNode,
    super.key,
  });

  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final int crossAxisCount;
  final double spacing;

  /// Width / height of one cell. Match it to the tile's real aspect ratio so
  /// rows do not keep a band of empty space above and below each card.
  final double childAspectRatio;

  /// Grid cells play the springy focus scale from [TvFocusable]: a brief
  /// overshoot to [focusBounceScale], then a rest at [focusScale], both above
  /// the unfocused size. Turn off for grids that must stay completely still.
  final bool focusBounce;

  /// Scale a focused cell settles at. Larger than the quiet 1.03 used by rails
  /// so the remote's position reads across a room.
  final double focusScale;

  /// Peak of the overshoot before the cell settles at [focusScale].
  final double focusBounceScale;

  /// Duration of the whole grow-then-settle movement.
  final Duration focusBounceDuration;

  /// Hands focus out of the pane when pressing left on the first column of any
  /// row (not just the very first cell).
  ///
  /// Defaults to the enclosing [TvPaneBoundary]'s left edge, so a page does
  /// not have to wire it: on the shell that is the sidebar.
  final VoidCallback? onExitLeft;

  /// Hands focus out of the pane when pressing right on the last column (or on
  /// the last item of a partially filled row).
  ///
  /// Defaults to the enclosing [TvPaneBoundary]'s right edge, so a page does
  /// not have to wire it: on the shell that is the sidebar.
  final VoidCallback? onExitRight;

  /// Hands focus back to the parent when pressing up on the first row,
  /// for example to return to a tab bar above the grid.
  final VoidCallback? onExitUp;
  final ValueChanged<int>? onItemActivate;

  /// Fires whenever a cell gains focus.
  ///
  /// Used by paged feeds to prefetch the next page as soon as the remote
  /// reaches the last visible row, so scrolling never hits a hard bottom.
  final ValueChanged<int>? onItemFocused;
  final FocusNode? trailingFocusNode;

  /// Optional first cell node owned by the caller.
  ///
  /// Lets the control above the grid hand focus straight to its first card
  /// (geometry is unreliable for a full-width grid). External nodes are never
  /// disposed here; pass a stable node for the lifetime of the grid.
  final FocusNode? firstNode;

  @override
  State<TvGrid<T>> createState() => _TvGridState<T>();
}

class _TvGridState<T> extends State<TvGrid<T>> {
  /// Room inside the viewport for the focused tile's 1.12 bounce peak and
  /// glow. A centre-origin scale pushes half the extra width past each edge;
  /// 8px (the old 1.03-scale inset) clipped the corners of the first/last
  /// column at the new peak.
  static const double _edgeInset = 24;

  final ScrollController _scroll = ScrollController();
  final Map<int, FocusNode> _nodes = <int, FocusNode>{};

  int _revision = 0;
  int? _targetIndex;
  int? _issuedIndex;
  int? _focusedIndex;
  int _columns = 1;
  double _rowHeight = 1;

  FocusNode _node(int index) => _nodes.putIfAbsent(
    index,
    () => index == 0 && widget.firstNode != null
        ? widget.firstNode!
        : FocusNode(debugLabel: 'TvGrid-$index'),
  );

  void _cancelMoves() {
    _revision++;
    _targetIndex = null;
    _issuedIndex = null;
  }

  @override
  void didUpdateWidget(TvGrid<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_targetIndex != null &&
        (_targetIndex! < 0 || _targetIndex! >= widget.items.length)) {
      _cancelMoves();
    }
    if (_focusedIndex != null && _focusedIndex! >= widget.items.length) {
      final next = widget.items.isEmpty ? null : widget.items.length - 1;
      _focusedIndex = next;
      if (next != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _node(next).requestFocus();
        });
      }
    }
  }

  @override
  void dispose() {
    _revision++;
    _scroll.dispose();
    for (final node in _nodes.values) {
      if (node != widget.firstNode) node.dispose();
    }
    super.dispose();
  }

  Future<void> _moveTo(int index) async {
    if (index < 0 || index >= widget.items.length) return;
    final ticket = ++_revision;
    _targetIndex = index;

    if (_scroll.hasClients) {
      final row = index ~/ _columns;
      final top = _edgeInset + row * _rowHeight;
      final bottom = top + _rowHeight;
      final viewportTop = _scroll.offset;
      final viewportBottom = viewportTop + _scroll.position.viewportDimension;
      if (top < viewportTop || bottom > viewportBottom) {
        final destination =
            (top < viewportTop
                    ? top - _edgeInset
                    : bottom - _scroll.position.viewportDimension + _edgeInset)
                .clamp(0.0, _scroll.position.maxScrollExtent);
        await _scroll.animateTo(
          destination,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
        );
      }
    }

    if (!mounted || ticket != _revision || index >= widget.items.length) {
      return;
    }
    WidgetsBinding.instance.ensureVisualUpdate();
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || ticket != _revision || index >= widget.items.length) {
      return;
    }
    _issuedIndex = index;
    _node(index).requestFocus();
  }

  void _exitLeft(BuildContext context) {
    final callback = widget.onExitLeft;
    if (callback != null) {
      callback();
      return;
    }
    TvPaneBoundary.maybeOf(context)?.exitLeft();
  }

  void _exitRight(BuildContext context) {
    final callback = widget.onExitRight;
    if (callback != null) {
      callback();
      return;
    }
    TvPaneBoundary.maybeOf(context)?.exitRight();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = math.max(1, widget.crossAxisCount);
      final contentWidth = math.max(0.0, constraints.maxWidth - 2 * _edgeInset);
      final cellWidth = math.max(
        1.0,
        (contentWidth - (columns - 1) * widget.spacing) / columns,
      );
      _columns = columns;
      final ratio = widget.childAspectRatio <= 0
          ? 1.0
          : widget.childAspectRatio;
      _rowHeight = cellWidth / ratio + widget.spacing;

      return Focus(
        canRequestFocus: false,
        skipTraversal: true,
        child: GridView.builder(
          controller: _scroll,
          padding: const EdgeInsets.all(_edgeInset),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: widget.spacing,
            mainAxisSpacing: widget.spacing,
            childAspectRatio: ratio,
          ),
          itemCount: widget.items.length,
          itemBuilder: (context, index) => Focus(
            key: ValueKey<int>(index),
            canRequestFocus: false,
            onKeyEvent: (_, event) {
              if (event is KeyUpEvent) return KeyEventResult.ignored;
              final key = event.logicalKey;
              final int? next;
              if (key == LogicalKeyboardKey.arrowLeft) {
                // Symmetric to the right edge: the first column of *any* row
                // is a left-edge miss, so the remote reaches the sidebar from
                // every row instead of only from the very first cell.
                final bool firstColumn = index % columns == 0;
                if (firstColumn) {
                  _cancelMoves();
                  _exitLeft(context);
                  return KeyEventResult.handled;
                }
                next = index - 1;
              } else if (key == LogicalKeyboardKey.arrowRight) {
                // A row is a closed band. Crossing into the next row on a
                // right press means the remote can never reach the sidebar
                // from the grid, which is the one direction a TV user expects
                // to work from the edge of the screen.
                final bool lastColumn = (index + 1) % columns == 0;
                if (lastColumn || index + 1 >= widget.items.length) {
                  _cancelMoves();
                  _exitRight(context);
                  return KeyEventResult.handled;
                }
                next = index + 1;
              } else if (key == LogicalKeyboardKey.arrowUp) {
                next = index - columns;
              } else if (key == LogicalKeyboardKey.arrowDown) {
                next = index + columns;
              } else {
                return KeyEventResult.ignored;
              }

              if (next < 0 || next >= widget.items.length) {
                // Keep navigation inside this pane. A downward miss hands
                // focus to an optional trailing control (e.g. load-more).
                if (key == LogicalKeyboardKey.arrowUp && index < columns) {
                  _cancelMoves();
                  widget.onExitUp?.call();
                } else if (key == LogicalKeyboardKey.arrowDown) {
                  final trailing = widget.trailingFocusNode;
                  if (trailing != null && trailing.canRequestFocus) {
                    trailing.requestFocus();
                  }
                }
                return KeyEventResult.handled;
              }
              _moveTo(next);
              return KeyEventResult.handled;
            },
            child: TvFocusable(
              key: ValueKey<int>(index),
              focusNode: _node(index),
              // TvGrid scrolls the target into view before requesting focus;
              // a second `ensureVisible` here fights that animation.
              revealOnFocus: false,
              focusBounce: widget.focusBounce,
              focusScale: widget.focusScale,
              focusBounceScale: widget.focusBounceScale,
              focusBounceDuration: widget.focusBounceDuration,
              onActivate: () => widget.onItemActivate?.call(index),
              onFocusChanged: (focused) {
                if (focused) {
                  _focusedIndex = index;
                  widget.onItemFocused?.call(index);
                  if (_issuedIndex == index) {
                    _issuedIndex = null;
                    if (_targetIndex == index) _targetIndex = null;
                  } else {
                    _cancelMoves();
                  }
                } else if (_focusedIndex == index) {
                  _focusedIndex = null;
                }
              },
              child: widget.itemBuilder(context, widget.items[index], index),
            ),
          ),
        ),
      );
    },
  );
}
