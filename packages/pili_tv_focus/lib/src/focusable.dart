import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'navigation.dart';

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
    super.key,
  });

  final Widget child;
  final VoidCallback? onActivate;
  final bool autofocus;
  final FocusNode? focusNode;
  final bool highlight;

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
  /// Thickness of the focus rim, drawn just outside the content.
  static const double _rimWidth = 1;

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
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted || !_node.hasFocus) return;
        await Scrollable.ensureVisible(
          context,
          alignment: 0.5,
          duration: const Duration(milliseconds: 100),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final focused = _node.hasFocus;
    final primary = Theme.of(context).colorScheme.primary;

    Widget visual = ExcludeFocus(child: widget.child);
    if (widget.highlight) {
      // The rim is painted *outside* the child bounds so the content can fill
      // the whole tile: no inner padding, no shrinking border.
      visual = AnimatedScale(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOutCubic,
        scale: focused ? 1.03 : 1.0,
        child: Stack(
          clipBehavior: Clip.none,
          fit: StackFit.passthrough,
          children: <Widget>[
            visual,
            if (focused)
              Positioned(
                left: -_rimWidth,
                top: -_rimWidth,
                right: -_rimWidth,
                bottom: -_rimWidth,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: primary, width: _rimWidth),
                      boxShadow: <BoxShadow>[
                        // Deliberately faint: the rim alone marks focus.
                        BoxShadow(
                          color: primary.withValues(alpha: 0.08),
                          blurRadius: 8,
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
