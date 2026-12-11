import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

import 'playback_controller.dart';
import 'player_labels.dart';

/// Video surface plus a TV-focusable control bar.
///
/// The whole surface is one focus target ([primaryFocusNode]) so the remote can
/// always land on the preview — including while it is still loading or has
/// failed, where the old build rendered no focusable element at all. Pressing
/// OK on the surface toggles play/pause when ready and retries when failed.
/// The surface itself is deliberately **not** highlighted when focused (no
/// rim, no glow, no scale): on a TV the picture should never be framed or
/// shrunk, and the remote's presence is shown by the control bar instead.
///
/// The control bar follows the flutter_hongguo TV treatment: a solid dark
/// strip docked to the bottom with a single horizontal row of text actions
/// (play/pause, −10s, +10s, fullscreen, back), mirroring that project's
/// [TvPlayerSurface]. [title] is shown above the row so the detail page can
/// drop its own header and let the picture run edge-to-edge.
///
/// Two presentations, one widget so the platform texture is never rebuilt:
/// * Inline preview: the picture is completely clean — no control bar, no
///   corner button. Two OK presses in quick succession expand it to fullscreen
///   ([_doubleConfirmWindow]); one OK is play/pause.
/// * Fullscreen: the text control bar is shown, then auto-hidden after a short
///   idle period (like flutter_hongguo). Any remote activity brings it back.
///   ArrowDown moves the remote into the bar, ArrowUp returns to the picture.
///
/// Rebuild scopes matter here: the outer [AnimatedBuilder] listens to the
/// controller, which now only fires on status / playing-flag changes. The
/// timeline (bar + clock) listens to [TvPlaybackController.transport], and the
/// surface sits inside its own [RepaintBoundary] so a moving progress bar
/// cannot dirty the video layer.
class TvVideoPlayer extends StatefulWidget {
  const TvVideoPlayer({
    required this.controller,
    required this.posterUrl,
    this.title,
    this.fullscreen = false,
    this.autofocus = false,
    this.onToggleFullscreen,
    this.onExit,
    this.onNavigateRight,
    this.primaryFocusNode,
    super.key,
  });

  final TvPlaybackController controller;

  /// Shown behind the video until the first frame is available.
  final String posterUrl;

  /// Optional title rendered in the control bar, replacing a separate header.
  final String? title;

  final bool fullscreen;

  /// Whether the surface claims focus when the player appears. The overview
  /// sets this so entering a detail page lands the remote on the picture.
  final bool autofocus;

  final VoidCallback? onToggleFullscreen;

  /// Optional exit action rendered as a text button in the control bar.
  final VoidCallback? onExit;

  /// Optional handler for ArrowRight while the surface owns the remote.
  ///
  /// A TV picture fills its pane, so the default geometric traversal finds
  /// nothing to the right of it: the surrounding page has to move focus
  /// explicitly. The detail page uses this to hand the remote to its tab
  /// column, which is what makes left/right between the preview and the list
  /// symmetrical. `null` leaves the key unhandled.
  final VoidCallback? onNavigateRight;

  /// Owns focus for the whole surface, so a caller can hand it focus when the
  /// player appears or when fullscreen is toggled. When `null`, an internal
  /// node is created.
  final FocusNode? primaryFocusNode;

  @override
  State<TvVideoPlayer> createState() => _TvVideoPlayerState();
}

class _TvVideoPlayerState extends State<TvVideoPlayer> {
  /// Fullscreen controls fade out after this much remote inactivity.
  static const Duration _controlsIdleTimeout = Duration(seconds: 5);

  /// How long a single OK press waits before it counts as play/pause, so a
  /// second press can be recognised as "enter fullscreen".
  static const Duration _doubleConfirmWindow = Duration(milliseconds: 320);

  FocusNode? _ownedNode;
  Timer? _idleTimer;

  /// Pending single-OK action. Only armed while an inline preview can be
  /// expanded, so fullscreen keeps an immediate play/pause.
  Timer? _confirmTimer;

  /// Wraps the fullscreen action row. Never focused itself; `hasFocus` tells
  /// the idle timer whether the remote is parked on a control.
  final FocusNode _controlsGroupNode = FocusNode(
    debugLabel: 'TvVideoPlayer-controls',
  );

  /// First action in the bar — the landing spot for ArrowDown off the picture.
  final FocusNode _firstControlNode = FocusNode(
    debugLabel: 'TvVideoPlayer-control-0',
  );

  /// Fullscreen control bar visibility. Inline never uses the full bar, so
  /// this only matters when [TvVideoPlayer.fullscreen] is true.
  bool _controlsVisible = true;

  TvPlayerLabels get _labels => TvPlayerLabels.ofLocale();

  FocusNode get _surfaceNode => widget.primaryFocusNode ?? _ownedNode!;

  /// Shorthand so the render helpers below read like the previous stateless
  /// version; the state owns the widget, not the other way round.
  TvPlaybackController get controller => widget.controller;
  String get posterUrl => widget.posterUrl;
  bool get fullscreen => widget.fullscreen;
  VoidCallback? get onToggleFullscreen => widget.onToggleFullscreen;
  VoidCallback? get onExit => widget.onExit;

  @override
  void initState() {
    super.initState();
    if (widget.primaryFocusNode == null) {
      _ownedNode = FocusNode(debugLabel: 'TvVideoPlayer');
    }
    _startIdle();
  }

  @override
  void didUpdateWidget(TvVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.primaryFocusNode != widget.primaryFocusNode) {
      if (widget.primaryFocusNode == null && _ownedNode == null) {
        _ownedNode = FocusNode(debugLabel: 'TvVideoPlayer');
      } else if (widget.primaryFocusNode != null && _ownedNode != null) {
        _ownedNode!.dispose();
        _ownedNode = null;
      }
    }
    if (oldWidget.fullscreen != widget.fullscreen) {
      // Entering fullscreen starts with the bar visible and a fresh idle
      // window; leaving it cancels any pending hide.
      _controlsVisible = true;
      _startIdle();
    }
  }

  @override
  void dispose() {
    _idleTimer?.cancel();
    _confirmTimer?.cancel();
    _ownedNode?.dispose();
    _controlsGroupNode.dispose();
    _firstControlNode.dispose();
    super.dispose();
  }

  /// (Re)start the fullscreen idle countdown. No-op for the inline preview,
  /// which never shows the full control bar.
  void _startIdle() {
    _idleTimer?.cancel();
    if (!widget.fullscreen) return;
    _idleTimer = Timer(_controlsIdleTimeout, () {
      if (!mounted || !widget.fullscreen) return;
      // The remote is on the bar: hiding it out from under the user would
      // both lose their place and drop the focus ring. Wait another window.
      if (_controlsGroupNode.hasFocus) {
        _startIdle();
        return;
      }
      setState(() => _controlsVisible = false);
      // The bar's buttons are gone: hand the remote back to the surface so a
      // direction key can wake the controls again.
      if (_surfaceNode.context != null) _surfaceNode.requestFocus();
    });
  }

  /// Moves the remote onto the first control, after the bar has been laid out.
  void _focusFirstControl() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _firstControlNode.requestFocus();
    });
  }

  /// Hands the remote back to the picture from a control or the button.
  void _focusSurface() {
    if (_surfaceNode.context == null) return;
    _surfaceNode.requestFocus();
    _startIdle();
  }

  /// Reveal the fullscreen controls and restart the idle window. Called on any
  /// remote activity (direction/confirm key) or a control activation.
  void _wake() {
    if (!widget.fullscreen) return;
    if (!_controlsVisible && mounted) setState(() => _controlsVisible = true);
    _startIdle();
  }

  /// One confirm action for the whole surface: retry a failed load, otherwise
  /// toggle playback (a no-op while still loading).
  void _activateSurface() {
    switch (widget.controller.status) {
      case TvPlaybackStatus.failed:
        widget.controller.retry();
      case TvPlaybackStatus.ready:
        widget.controller.togglePlay();
      case TvPlaybackStatus.idle:
      case TvPlaybackStatus.loading:
        break;
    }
  }

  /// Confirm on the picture.
  ///
  /// Inline: a single OK is play/pause, two OKs in quick succession expand to
  /// fullscreen. There is no on-screen button for that any more — on a TV the
  /// whole picture is the target, and a corner button only invited the remote
  /// into a dead end. The first press is held for [_doubleConfirmWindow] so a
  /// double press never pauses on its way into fullscreen.
  ///
  /// Fullscreen: plain play/pause, no double-press semantics.
  void _confirmSurface() {
    final VoidCallback? expand = widget.onToggleFullscreen;
    if (widget.fullscreen || expand == null) {
      _activateSurface();
      return;
    }
    if (_confirmTimer != null) {
      _confirmTimer!.cancel();
      _confirmTimer = null;
      expand();
      return;
    }
    _confirmTimer = Timer(_doubleConfirmWindow, () {
      _confirmTimer = null;
      if (mounted) _activateSurface();
    });
  }

  @override
  Widget build(BuildContext context) {
    final TvPlaybackController controller = widget.controller;
    // No focus ring: the picture is never framed, scaled or dimmed when the
    // remote lands on it. The control bar below is the focus cue instead.
    return Focus(
      focusNode: _surfaceNode,
      autofocus: widget.autofocus,
      onKeyEvent: (FocusNode node, KeyEvent event) {
        // Any remote activity on the surface reveals the (idle-hidden) fullscreen
        // controls and restarts the countdown. Do it on keydown only.
        if (widget.fullscreen &&
            event is KeyDownEvent &&
            node.hasFocus &&
            _isRemoteActivity(event.logicalKey)) {
          _wake();
        }
        // The picture covers its whole pane, so Flutter's geometric traversal
        // finds no sibling "below"/"to the right" of it — everything the remote
        // can reach lives *inside* this rectangle. Hand focus over by node
        // instead of relying on the default policy.
        if (node.hasFocus && event is KeyDownEvent) {
          final LogicalKeyboardKey key = event.logicalKey;
          if (widget.fullscreen) {
            if (key == LogicalKeyboardKey.arrowDown ||
                key == LogicalKeyboardKey.arrowUp) {
              _wake();
              if (controller.isReady && _controlsVisible) _focusFirstControl();
              return KeyEventResult.handled;
            }
          } else {
            final VoidCallback? right = widget.onNavigateRight;
            if (key == LogicalKeyboardKey.arrowRight && right != null) {
              right();
              return KeyEventResult.handled;
            }
          }
        }
        // Only the surface itself consumes confirm; a focused child control has
        // already handled its own key by the time the event bubbles here.
        if (!node.hasFocus || !isTvConfirmKey(event.logicalKey)) {
          return KeyEventResult.ignored;
        }
        if (event is KeyDownEvent) _confirmSurface();
        return KeyEventResult.handled;
      },
      child: GestureDetector(
        onTap: _activateSurface,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(_radius),
          child: ColoredBox(
            color: const Color(0xFF000000),
            child: AnimatedBuilder(
              animation: controller,
              builder: (BuildContext context, Widget? _) {
                return Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    RepaintBoundary(child: _buildSurface()),
                    if (controller.status == TvPlaybackStatus.loading)
                      _buildLoading(),
                    if (controller.status == TvPlaybackStatus.failed)
                      _buildFailure(),
                    // Inline keeps the picture completely clean (two OKs
                    // expand it); fullscreen shows the text bar, auto-hidden
                    // after idle.
                    if (controller.isReady &&
                        widget.fullscreen &&
                        _controlsVisible)
                      _buildControls(),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  /// Corner radius of the preview; fullscreen is square.
  double get _radius => widget.fullscreen ? 0 : 14;

  Widget _buildSurface() {
    if (!controller.isReady) {
      return Stack(
        fit: StackFit.expand,
        children: <Widget>[
          TvNetworkImage(posterUrl),
          const ColoredBox(color: Color(0x99000000)),
        ],
      );
    }
    // The texture is letterboxed here rather than inside [Video] so the black
    // bars belong to this layer and the poster below never shows through the
    // pillarbox on a 4:3 source.
    return ColoredBox(
      color: const Color(0xFF000000),
      child: Center(
        child: ValueListenableBuilder<double>(
          valueListenable: controller.aspectRatio,
          builder: (BuildContext context, double ratio, Widget? _) {
            return AspectRatio(
              aspectRatio: ratio,
              child: Video(
                controller: controller.videoController,
                // Our own remote-driven bar; media_kit's controls are
                // touch-first and would fight the focus system for keys.
                controls: _noControls,
                fit: BoxFit.contain,
                fill: const Color(0xFF000000),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const SizedBox(
            width: 34,
            height: 34,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: TvPalette.primary,
            ),
          ),
          const SizedBox(height: TvSpacing.md),
          Text(
            _labels.loading,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFailure() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(
            Icons.play_disabled_outlined,
            size: 40,
            color: TvPalette.onBackgroundMuted,
          ),
          const SizedBox(height: TvSpacing.sm),
          Text(
            _labels.failed,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: TvSpacing.md),
          // Visual affordance only: the whole surface is the focus target and
          // its confirm action retries a failed load. It still lights up when
          // the surface owns the remote, so OK has an obvious target.
          AnimatedBuilder(
            animation: _surfaceNode,
            builder: (BuildContext context, Widget? _) => _PlayerPill(
              label: _labels.retry,
              icon: Icons.refresh_rounded,
              highlighted: _surfaceNode.hasFocus,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    final TvPlayerLabels labels = _labels;
    final String? title = widget.title?.trim();
    // hongguo TV treatment: a solid dark strip docked to the bottom, title on
    // its own line, a compact timeline, then one horizontal row of text
    // actions. No icons, no round buttons, no glow — text is legible at 10 ft.
    return Align(
      alignment: Alignment.bottomCenter,
      child: ColoredBox(
        // Nearly opaque so subtitles behind the bar do not ghost through the
        // title and timeline, but a hair short of solid to stay hongguo-ish.
        color: const Color(0xF5000000),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            TvSpacing.lg,
            TvSpacing.sm,
            TvSpacing.lg,
            TvSpacing.md,
          ),
          // Groups the actions so ArrowUp anywhere in the bar returns to the
          // picture (the surface covers the whole screen, so the default
          // directional policy has nothing to hand focus back to).
          child: Focus(
            focusNode: _controlsGroupNode,
            canRequestFocus: false,
            onKeyEvent: (FocusNode _, KeyEvent event) {
              if (event is! KeyDownEvent) return KeyEventResult.ignored;
              if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                _focusSurface();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (title != null && title.isNotEmpty)
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: TvPalette.onBackground,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                const SizedBox(height: TvSpacing.xs),
                // Timeline only: the platform republishes a position roughly
                // twice a second, and neither the video surface nor the action
                // buttons should rebuild for it.
                ValueListenableBuilder<TvPlaybackProgress>(
                  valueListenable: controller.transport,
                  builder:
                      (
                        BuildContext context,
                        TvPlaybackProgress transport,
                        Widget? _,
                      ) => Row(
                        children: <Widget>[
                          Expanded(
                            child: _ProgressBar(value: transport.fraction),
                          ),
                          const SizedBox(width: TvSpacing.md),
                          Text(
                            '${_formatTime(transport.position)} / '
                            '${_formatTime(transport.duration)}',
                            style: const TextStyle(
                              color: TvPalette.onBackground,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              fontFeatures: <FontFeature>[
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ),
                ),
                const SizedBox(height: TvSpacing.xs),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: <Widget>[
                      _ControlText(
                        label: controller.isPlaying
                            ? labels.pause
                            : labels.play,
                        focusNode: _firstControlNode,
                        // Every control action re-arms the idle timer so the bar
                        // never vanishes mid-interaction.
                        onActivate: () {
                          _wake();
                          controller.togglePlay();
                        },
                      ),
                      _ControlText(
                        label: labels.back10,
                        onActivate: () {
                          _wake();
                          controller.seekBy(const Duration(seconds: -10));
                        },
                      ),
                      _ControlText(
                        label: labels.forward10,
                        onActivate: () {
                          _wake();
                          controller.seekBy(const Duration(seconds: 10));
                        },
                      ),
                      if (onToggleFullscreen != null)
                        _ControlText(
                          label: fullscreen
                              ? labels.exitFullscreen
                              : labels.fullscreen,
                          onActivate: onToggleFullscreen!,
                        ),
                      if (onExit != null)
                        _ControlText(label: labels.back, onActivate: onExit!),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Text control used across the bottom bar, matching hongguo's TV controls:
/// a plain label that only changes weight/colour when the remote lands on it.
/// No glow and no scale — the bar stays visually quiet while playing.
class _ControlText extends StatelessWidget {
  const _ControlText({
    required this.label,
    required this.onActivate,
    this.focusNode,
  });

  final String label;
  final VoidCallback onActivate;

  /// Supplied for the first action only, so the surface can land the remote on
  /// it without leaning on geometric traversal.
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return TvFocusable(
      focusNode: focusNode,
      onActivate: onActivate,
      focusScale: 1.0,
      rimWidth: 2,
      rimRadius: 8,
      glowRadius: 0,
      glowOpacity: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: TvSpacing.md,
          vertical: TvSpacing.sm,
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: TvPalette.onBackground,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// Non-focusable pill used for the failure retry affordance.
///
/// Sized like a real button rather than a caption: on a 10-foot UI the retry
/// action is the only thing the user can do on a dead preview.
class _PlayerPill extends StatelessWidget {
  const _PlayerPill({
    required this.label,
    required this.icon,
    this.highlighted = false,
  });

  final String label;
  final IconData icon;

  /// True while the preview owns the remote, so the pill reads as "press OK".
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      padding: const EdgeInsets.symmetric(
        horizontal: TvSpacing.xl - 4,
        vertical: TvSpacing.sm + 4,
      ),
      decoration: BoxDecoration(
        color: highlighted
            ? primary.withValues(alpha: 0.22)
            : TvPalette.surfaceRaised.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: primary, width: 2),
        boxShadow: highlighted
            ? <BoxShadow>[
                BoxShadow(
                  color: primary.withValues(alpha: 0.45),
                  blurRadius: 20,
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 24, color: TvPalette.onBackground),
          const SizedBox(width: TvSpacing.sm),
          Text(
            label,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 6,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(3),
        child: Stack(
          children: <Widget>[
            const Positioned.fill(child: ColoredBox(color: Color(0x4DFFFFFF))),
            FractionallySizedBox(
              widthFactor: value,
              child: const ColoredBox(color: TvPalette.primary),
            ),
          ],
        ),
      ),
    );
  }
}

/// media_kit renders its own touch-first controls unless told otherwise; the
/// TV bar below is remote-driven, so this layer stays empty.
Widget _noControls(VideoState state) => const SizedBox.shrink();

/// True for the remote keys that should wake the idle-hidden control bar.
bool _isRemoteActivity(LogicalKeyboardKey key) =>
    key == LogicalKeyboardKey.arrowLeft ||
    key == LogicalKeyboardKey.arrowRight ||
    key == LogicalKeyboardKey.arrowUp ||
    key == LogicalKeyboardKey.arrowDown ||
    isTvConfirmKey(key);

String _formatTime(Duration value) {
  final int total = value.inSeconds;
  final int hours = total ~/ 3600;
  final int minutes = (total % 3600) ~/ 60;
  final int seconds = total % 60;
  String two(int v) => v.toString().padLeft(2, '0');
  return hours > 0
      ? '$hours:${two(minutes)}:${two(seconds)}'
      : '${two(minutes)}:${two(seconds)}';
}
