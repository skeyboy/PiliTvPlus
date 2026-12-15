library;

import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Target scroll offset that brings an item into view, or `null` when it is
/// already fully visible.
///
/// [itemStart] / [itemEnd] are the item's edges along the scroll axis in the
/// viewport's coordinate space (i.e. after applying the current scroll
/// offset); [viewportExtent] is the viewport's size along that axis. The
/// result only moves far enough to bring the item inside the [margin] band —
/// it never re-centres an item that is already on screen, so stepping through
/// visible entries does not make the whole scrollable drift on every press.
double? revealTargetOffset({
  required double itemStart,
  required double itemEnd,
  required double viewportExtent,
  required double pixels,
  required double minExtent,
  required double maxExtent,
  double margin = 12,
}) {
  double? target;
  if (itemStart < margin) {
    target = pixels + itemStart - margin;
  } else if (itemEnd > viewportExtent - margin) {
    target = pixels + itemEnd - (viewportExtent - margin);
  }
  if (target == null) return null;
  if (minExtent > maxExtent) return null;
  return target.clamp(minExtent, maxExtent).toDouble();
}

/// Scrolls [context]'s enclosing scrollable just enough to show it.
///
/// Replaces `Scrollable.ensureVisible(alignment: ...)` for focus reveals: that
/// API always animates the item to a fixed alignment, even when it is already
/// comfortably visible, and when both [TvFocusable] and its host scheduled one
/// the two animations fought over the same viewport (the sidebar/tab-strip
/// wobble). This runs a single animation, only when the item is outside the
/// viewport (minus [margin]), and only for the minimal distance.
void revealInScrollable(
  BuildContext context, {
  Duration duration = const Duration(milliseconds: 120),
  Curve curve = Curves.easeOutCubic,
  double margin = 12,
}) {
  final ScrollableState? scrollable = Scrollable.maybeOf(context);
  if (scrollable == null) return;
  final ScrollPosition position = scrollable.position;
  if (!position.hasViewportDimension || !position.hasContentDimensions) {
    return;
  }
  final RenderObject? itemObject = context.findRenderObject();
  if (itemObject is! RenderBox || !itemObject.attached || !itemObject.hasSize) {
    return;
  }
  final RenderAbstractViewport? abstractViewport =
      RenderAbstractViewport.maybeOf(itemObject);
  final RenderObject? viewportObject = abstractViewport is RenderBox
      ? abstractViewport
      : scrollable.context.findRenderObject();
  if (viewportObject is! RenderBox ||
      !viewportObject.attached ||
      !viewportObject.hasSize) {
    return;
  }
  final Offset offset = itemObject.localToGlobal(
    Offset.zero,
    ancestor: viewportObject,
  );
  final bool horizontal = position.axis == Axis.horizontal;
  final double start = horizontal ? offset.dx : offset.dy;
  final double extent = horizontal ? itemObject.size.width : itemObject.size.height;
  final double? target = revealTargetOffset(
    itemStart: start,
    itemEnd: start + extent,
    viewportExtent: position.viewportDimension,
    pixels: position.pixels,
    minExtent: position.minScrollExtent,
    maxExtent: position.maxScrollExtent,
    margin: margin,
  );
  if (target == null || (target - position.pixels).abs() < 0.5) return;
  unawaited(
    position.animateTo(target, duration: duration, curve: curve),
  );
}
