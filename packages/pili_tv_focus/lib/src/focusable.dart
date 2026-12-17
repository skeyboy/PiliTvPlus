import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'navigation.dart';
import 'reveal.dart';

/// Absolute focus scale at a normalized point in the bounce animation.
///
/// [progress] is clamped to `0..1`. The first [riseFraction] of the timeline
/// grows the tile from [restScale] to [peakScale] — the deliberate overshoot —
/// then it eases back to [settleScale], which stays above [restScale] so the
/// remote's position is still obvious once the movement is over.
///
/// Kept as a pure function of its inputs so the shape of the bounce can be
/// unit tested without pumping an animation clock.
double focusBounceScale(
  double progress, {
  required double restScale,
  required double peakScale,
  required double settleScale,
  double riseFraction = 0.4,
}) {
  final double split = riseFraction.clamp(0.05, 0.95);
  final double t = progress.clamp(0.0, 1.0);
  if (t <= split) {
    final double p = (t / split).clamp(0.0, 1.0);
    return restScale + (peakScale - restScale) * Curves.easeOut.transform(p);
  }
  final double p = ((t - split) / (1.0 - split)).clamp(0.0, 1.0);
  return peakScale + (settleScale - peakScale) * Curves.easeInOut.transform(p);
}

/// Curve adapter that lets [AnimatedScale] drive the bounce above.
///
/// [AnimatedScale] interpolates `rest -> settle`; dividing the absolute scale
/// by that range converts it back into the tween fraction the animation
/// expects, values above `1.0` included — that is the overshoot.
class FocusBounceCurve extends Curve {
  const FocusBounceCurve({
    required this.peakScale,
    required this.settleScale,
    this.restScale = 1.0,
    this.riseFraction = 0.4,
  });

  /// Highest scale reached on the way up.
  final double peakScale;

  /// Scale the tile rests at while focused.
  final double settleScale;

  /// Scale while unfocused.
  final double restScale;

  /// Share of the timeline spent growing to [peakScale].
  final double riseFraction;

  @override
  double transformInternal(double t) {
    final double range = settleScale - restScale;
    if (range == 0) return 1.0;
    return (focusBounceScale(
              t,
              restScale: restScale,
              peakScale: peakScale,
              settleScale: settleScale,
              riseFraction: riseFraction,
            ) -
            restScale) /
        range;
  }
}

/// A single semantic / keyboard target; its child is visual only.
///
/// Handles OK / Enter / Space on KeyDown (ignoring repeats), reveals itself in
/// any enclosing scrollable when focused, and optionally draws the TV focus
/// treatment: a slight scale-up, a rim and a soft glow.
class TvFocusable extends StatefulWidget {
  const TvFocusable({
    required this.child,
    this.onActivate,
    this.autofocus = false,
    this.focusNode,
    this.highlight = true,
    this.revealOnFocus = true,
    this.onFocusChanged,
    this.focusScale = 1.03,
    this.focusBounce = false,
    this.focusBounceScale = 1.12,
    this.focusBounceDuration = const Duration(milliseconds: 280),
    this.focusBounceRise = 0.4,
    this.rimWidth = 1,
    this.rimRadius = 15,
    this.glowRadius = 8,
    this.glowOpacity = 0.08,
    super.key,
  });

  final Widget child;
  final VoidCallback? onActivate;
  final bool autofocus;
  final FocusNode? focusNode;
  final bool highlight;

  /// How much the content grows when focused.
  ///
  /// 1.03 is the quiet default for dense grids and the sidebar. Hero surfaces
  /// (the detail page's recommendation cards) pass a larger value so the
  /// remote's position is obvious from across a room.
  final double focusScale;

  /// Plays a short overshoot on focus: grow past [focusScale] to
  /// [focusBounceScale], then settle back to [focusScale].
  ///
  /// Off by default, so player controls and side rails keep their quiet
  /// 150ms ease-out. [TvGrid] turns it on for its cells.
  final bool focusBounce;

  /// Peak of the overshoot; must exceed [focusScale] to be visible.
  final double focusBounceScale;

  /// Length of the whole grow-then-settle movement.
  final Duration focusBounceDuration;

  /// Share of [focusBounceDuration] spent growing to [focusBounceScale].
  final double focusBounceRise;

  /// Thickness of the rim. Kept at 1 outside hero surfaces: a thicker rim on
  /// every grid cell reads as noise.
  final double rimWidth;

  /// Corner radius of the rim; must match the child's own radius.
  final double rimRadius;

  /// Blur of the focus glow, and how opaque it is.
  final double glowRadius;
  final double glowOpacity;

  /// Scrolls this widget into view when it gains focus.
  ///
  /// On for anything living in a plain scroll view (sidebar rail, tab strip).
  /// Off for cells inside [TvGrid], which scrolls the target into view *before*
  /// focusing it; letting both run meant two animations fought over the same
  /// viewport on every D-pad press — visible as a wobble, and two extra frames
  /// of layout per key.
  final bool revealOnFocus;

  final ValueChanged<bool>? onFocusChanged;

  @override
  State<TvFocusable> createState() => _TvFocusableState();
}

class _TvFocusableState extends State<TvFocusable> {
  late FocusNode _node;
  LogicalKeyboardKey? _pressedConfirm;

  bool get _ownsNode => widget.focusNode == null;

  @override
  void initState() {
    super.initState();
    _node = widget.focusNode ?? FocusNode(debugLabel: 'TvFocusable');
  }

  @override
  void didUpdateWidget(TvFocusable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      if (oldWidget.focusNode == null) _node.dispose();
      _node = widget.focusNode ?? FocusNode(debugLabel: 'TvFocusable');
      _pressedConfirm = null;
    }
  }

  @override
  void dispose() {
    if (_ownsNode) _node.dispose();
    super.dispose();
  }

  void _activate() => widget.onActivate?.call();

  void _handleFocusChange(bool focused) {
    if (!focused) _pressedConfirm = null;
    widget.onFocusChanged?.call(focused);
    if (!mounted) return;
    setState(() {});
    if (focused && widget.revealOnFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_node.hasFocus) return;
        revealInScrollable(
          context,
          duration: const Duration(milliseconds: 100),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final focused = _node.hasFocus;
    final bool reducedMotion = MediaQuery.disableAnimationsOf(context);
    final primary = Theme.of(context).colorScheme.primary;

    Widget visual = ExcludeFocus(child: widget.child);
    if (widget.highlight) {
      // The rim is painted *outside* the child bounds so the content can fill
      // the whole tile: no inner padding, no shrinking border.
      final double rim = widget.rimWidth;
      final Curve scaleCurve;
      final Duration scaleDuration;
      if (focused && widget.focusBounce && !reducedMotion) {
        // Guard against a misconfigured peak: the settle scale is always the
        // floor, so the second half of the curve can only shrink back to it.
        final double peak = widget.focusBounceScale > widget.focusScale
            ? widget.focusBounceScale
            : widget.focusScale;
        scaleCurve = FocusBounceCurve(
          peakScale: peak,
          settleScale: widget.focusScale,
          riseFraction: widget.focusBounceRise,
        );
        scaleDuration = widget.focusBounceDuration;
      } else {
        scaleCurve = Curves.easeOutCubic;
        scaleDuration = const Duration(milliseconds: 150);
      }
      visual = AnimatedScale(
        duration: reducedMotion ? Duration.zero : scaleDuration,
        curve: scaleCurve,
        scale: focused && !reducedMotion ? widget.focusScale : 1.0,
        child: Stack(
          clipBehavior: Clip.none,
          fit: StackFit.passthrough,
          children: <Widget>[
            visual,
            if (focused)
              Positioned(
                left: -rim,
                top: -rim,
                right: -rim,
                bottom: -rim,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(widget.rimRadius),
                      border: Border.all(color: primary, width: rim),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: primary.withValues(alpha: widget.glowOpacity),
                          blurRadius: widget.glowRadius,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    return Semantics(
      button: widget.onActivate != null,
      focused: focused,
      child: Actions(
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              _activate();
              return null;
            },
          ),
        },
        child: Focus(
          focusNode: _node,
          autofocus: widget.autofocus,
          onFocusChange: _handleFocusChange,
          onKeyEvent: (_, event) {
            if (!isTvConfirmKey(event.logicalKey)) {
              return KeyEventResult.ignored;
            }
            if (event is KeyDownEvent && _pressedConfirm == null) {
              _pressedConfirm = event.logicalKey;
              _activate();
            } else if (event is KeyUpEvent &&
                _pressedConfirm == event.logicalKey) {
              _pressedConfirm = null;
            }
            return KeyEventResult.handled;
          },
          child: GestureDetector(onTap: widget.onActivate, child: visual),
        ),
      ),
    );
  }
}
