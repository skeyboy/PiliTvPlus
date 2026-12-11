import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'back_dispatcher.dart';
import 'pane_boundary.dart';

/// Confirm / OK keys shared by the focusable widgets and the navigation root.
bool isTvConfirmKey(LogicalKeyboardKey key) =>
    key == LogicalKeyboardKey.select ||
    key == LogicalKeyboardKey.enter ||
    key == LogicalKeyboardKey.numpadEnter ||
    key == LogicalKeyboardKey.space ||
    key == LogicalKeyboardKey.gameButtonA;

/// Back / Escape keys shared by the navigation root and the back dispatcher.
bool isTvBackKey(LogicalKeyboardKey key) =>
    key == LogicalKeyboardKey.escape ||
    key == LogicalKeyboardKey.goBack ||
    key == LogicalKeyboardKey.gameButtonB;

/// Unconsumed D-pad navigation for TV remotes.
///
/// Requests focus using geometry (Flutter's own "overlap the source band, then
/// nearest edge" rule) across every focusable node in the nearest scope,
/// without the `Scrollable` restriction of the default traversal policy. All
/// four arrows are consumed so the enclosing page never scrolls instead.
class TvNavigation extends StatelessWidget {
  const TvNavigation({required this.child, super.key});

  final Widget child;

  /// Pick the focus target in [direction] by global layout position.
  ///
  /// Returns `false` when nothing lies in that direction, leaving the caller
  /// to decide whether to fall back or handle the pane edge.
  static bool focusInDirection(FocusNode? from, TraversalDirection direction) {
    final scope = from?.nearestScope;
    if (from == null || scope == null) return false;
    final source = _globalRect(from);
    if (source == null) return false;

    final vertical =
        direction == TraversalDirection.up ||
        direction == TraversalDirection.down;
    final forward =
        direction == TraversalDirection.down ||
        direction == TraversalDirection.right;

    final ahead = <(FocusNode, Rect)>[];
    for (final node in scope.traversalDescendants) {
      if (node == from || !node.canRequestFocus || node.skipTraversal) {
        continue;
      }
      final rect = _globalRect(node);
      if (rect == null) continue;
      final beyond = vertical
          ? (forward ? rect.top - source.bottom : source.top - rect.bottom)
          : (forward ? rect.left - source.right : source.left - rect.right);
      if (beyond < 0) continue;
      ahead.add((node, rect));
    }
    if (ahead.isEmpty) return false;

    bool inBand(Rect rect) => vertical
        ? rect.left < source.right && rect.right > source.left
        : rect.top < source.bottom && rect.bottom > source.top;
    final banded = ahead.where((entry) => inBand(entry.$2)).toList();
    final candidates = banded.isEmpty ? ahead : banded;

    double primary(Rect rect) => vertical
        ? rect.center.dy - source.center.dy
        : rect.center.dx - source.center.dx;
    double cross(Rect rect) => vertical
        ? rect.center.dx - source.center.dx
        : rect.center.dy - source.center.dy;

    candidates.sort((a, b) {
      final byPrimary = primary(a.$2).abs().compareTo(primary(b.$2).abs());
      if (byPrimary != 0) return byPrimary;
      if (banded.isEmpty) {
        return cross(a.$2).abs().compareTo(cross(b.$2).abs());
      }
      final sourceCross = vertical ? source.center.dx : source.center.dy;
      final sourceStart = vertical ? source.left : source.top;
      final sourceEnd = vertical ? source.right : source.bottom;

      double start(Rect rect) => vertical ? rect.left : rect.top;
      double end(Rect rect) => vertical ? rect.right : rect.bottom;

      bool covers(Rect rect) {
        final s = start(rect), e = end(rect);
        return s <= sourceCross && sourceCross <= e;
      }

      double overlap(Rect rect) {
        final shared = (end(rect) < sourceEnd ? end(rect) : sourceEnd) -
            (start(rect) > sourceStart ? start(rect) : sourceStart);
        return shared > 0 ? shared : 0;
      }

      double gap(Rect rect) {
        final s = start(rect), e = end(rect);
        if (sourceCross < s) return s - sourceCross;
        if (sourceCross > e) return sourceCross - e;
        return 0;
      }

      final aCovers = covers(a.$2), bCovers = covers(b.$2);
      if (aCovers != bCovers) return aCovers ? -1 : 1;
      if (aCovers) return cross(a.$2).abs().compareTo(cross(b.$2).abs());
      if (candidates.every(
        (entry) =>
            start(entry.$2) >= sourceStart && end(entry.$2) <= sourceEnd,
      )) {
        return 0;
      }
      final byOverlap = overlap(b.$2).compareTo(overlap(a.$2));
      if (byOverlap != 0) return byOverlap;
      final byGap = gap(a.$2).compareTo(gap(b.$2));
      if (byGap != 0) return byGap;
      return cross(a.$2).abs().compareTo(cross(b.$2).abs());
    });

    candidates.first.$1.requestFocus();
    return true;
  }

  /// Visible, laid-out global box of a node, or `null` if it cannot be a
  /// remote target (offstage, unpainted, zero-sized, etc.).
  static Rect? _globalRect(FocusNode node) {
    final context = node.context;
    if (context == null || !context.mounted) return null;
    final object = context.findRenderObject();
    if (object is! RenderBox || !object.attached) return null;
    try {
      if (!object.hasSize || object.size.isEmpty) return null;
      if (!Visibility.of(context)) return null;
      for (
        RenderObject? current = object;
        current != null;
        current = current.parent
      ) {
        if (!current.attached) return null;
        if (current is RenderOffstage && current.offstage) return null;
        if (current is RenderSliverOpacity && current.opacity == 0) {
          return null;
        }
        final parent = current.parent;
        if (parent != null && !parent.paintsChild(current)) return null;
      }
      final rect = node.rect;
      if (rect.isEmpty || !rect.width.isFinite || !rect.height.isFinite) {
        return null;
      }
      return rect;
    } on FlutterError {
      return null;
    }
  }

  /// A single-line editor gives its vertical arrows back to the remote: the
  /// caret has nowhere to go. Horizontal arrows and confirm stay with it.
  static bool _editorGivesVerticalArrows(
    EditableTextState editor,
    KeyEvent event,
  ) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) return false;
    final vertical =
        event.logicalKey == LogicalKeyboardKey.arrowUp ||
        event.logicalKey == LogicalKeyboardKey.arrowDown;
    return vertical && (editor.widget.maxLines ?? 1) <= 1;
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onKeyEvent: (_, event) {
      if (event is KeyUpEvent) return KeyEventResult.ignored;
      final primary = FocusManager.instance.primaryFocus;
      final context = primary?.context;
      final editor =
          context?.findAncestorStateOfType<EditableTextState>();
      if (editor != null && !_editorGivesVerticalArrows(editor, event)) {
        return KeyEventResult.ignored;
      }

      if (isTvBackKey(event.logicalKey)) {
        if (event is KeyDownEvent && context != null) {
          TvBackDispatcher.dispatch(context);
        }
        return KeyEventResult.handled;
      }

      final direction = switch (event.logicalKey) {
        LogicalKeyboardKey.arrowUp => TraversalDirection.up,
        LogicalKeyboardKey.arrowDown => TraversalDirection.down,
        LogicalKeyboardKey.arrowLeft => TraversalDirection.left,
        LogicalKeyboardKey.arrowRight => TraversalDirection.right,
        _ => null,
      };
      if (direction != null) {
        final moved =
            focusInDirection(primary, direction) ||
            (primary?.focusInDirection(direction) ?? false);
        if (!moved && direction == TraversalDirection.left && context != null) {
          TvPaneBoundary.maybeOf(context)?.exitLeft();
        }
        return KeyEventResult.handled;
      }

      if (isTvConfirmKey(event.logicalKey)) {
        if (event is KeyDownEvent && context != null) {
          Actions.maybeInvoke(context, const ActivateIntent());
        }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child: child,
  );
}
