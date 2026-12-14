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
    this.onToggleEpisodes,
    this.overlayOpen = false,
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

  /// When set (fullscreen only), an "Episodes" control and the remote's Menu
  /// key toggle the host's episode sheet. Null hides both so videos without a
  /// season never offer an empty menu.
  final VoidCallback? onToggleEpisodes;

  /// True while a host overlay (the fullscreen episode sheet) owns the remote.
  ///
  /// The idle timer normally hands focus back to the picture when the bar goes
  /// away; with an overlay up that would silently relocate the remote out of
  /// the overlay a few seconds after it opened.
  final bool overlayOpen;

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

  /// Step for a single ArrowLeft / ArrowRight press on the fullscreen picture.
  ///
  /// TV remotes have no scrubber to grab, so the left/right keys are the
  /// primary seek gesture. Matches the ±10s buttons in the control bar.
  static const Duration _seekStep = Duration(seconds: 10);

  /// How long the on-picture seek hint stays up after a left/right press.
  static const Duration _seekHintDuration = Duration(milliseconds: 900);

  FocusNode? _ownedNode;
  Timer? _idleTimer;
  Timer? _seekHintTimer;

  /// Transient "快进/快退" cue shown over the picture while seeking with the
  /// D-pad. A [ValueNotifier] keeps the ticking timeline from rebuilding it.
  final ValueNotifier<_SeekHint?> _seekHint = ValueNotifier<_SeekHint?>(null);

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
    _seekHintTimer?.cancel();
    _seekHint.dispose();
    _ownedNode?.dispose();
    _controlsGroupNode.dispose();
    _firstControlNode.dispose();
    super.dispose();
  }

  /// Seeks by one [_seekStep] and shows a short on-picture cue.
  ///
  /// Only called while the picture itself owns the remote (see the ArrowLeft /
  /// ArrowRight branch in [build]) so it never steals a left/right press that
  /// is moving focus between control-bar buttons.
  void _seekOnPicture(bool forward) {
    _wake();
    if (!controller.isReady) return;
    controller.seekBy(forward ? _seekStep : -_seekStep);
    _seekHint.value = _SeekHint(forward: forward, label: forward ? _labels.seekForwardHint : _labels.seekBackHint);
    _seekHintTimer?.cancel();
    _seekHintTimer = Timer(_seekHintDuration, () {
      if (!mounted) return;
      _seekHint.value = null;
    });
  }

  /// (Re)start the fullscreen idle countdown. No-op for the inline preview,
  /// which never shows the full control bar.
  void _startIdle() {
    _idleTimer?.cancel();
    if (!widget.fullscreen) return;
    _idleTimer = Timer(_controlsIdleTimeout, () {
      if (!mounted || !widget.fullscreen) return;
      // An overlay owns the remote: neither hiding the bar nor pulling focus
      // back to the picture is wanted while it is up.
      if (widget.overlayOpen) {
        _startIdle();
        return;
      }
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
        if (event is KeyDownEvent) {
          final LogicalKeyboardKey key = event.logicalKey;
          // Menu is handled before the focus check: while the control bar owns
          // the remote the surface itself is not the focused node, and the key
          // still has to work from there (it is the only way back out of the
          // sheet when the user opened it from a control).
          if (widget.fullscreen &&
              key == LogicalKeyboardKey.contextMenu &&
              widget.onToggleEpisodes != null) {
            widget.onToggleEpisodes!.call();
            return KeyEventResult.handled;
          }
          if (node.hasFocus) {
            if (widget.fullscreen) {
              // Left/right on the picture is the TV-native seek gesture: a
              // remote has no scrubber to grab. Consume it only when ready so
              // a failed/loading picture still lets the D-pad move focus out.
              // While a control-bar button owns the remote, node.hasFocus is
              // false and these keys keep moving focus between buttons.
              if ((key == LogicalKeyboardKey.arrowLeft ||
                      key == LogicalKeyboardKey.arrowRight) &&
                  controller.isReady) {
                _seekOnPicture(key == LogicalKeyboardKey.arrowRight);
                return KeyEventResult.handled;
              }
              if (key == LogicalKeyboardKey.arrowDown ||
                  key == LogicalKeyboardKey.arrowUp) {
                _wake();
                if (controller.isReady && _controlsVisible) {
                  _focusFirstControl();
                }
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
                    // Seek cue sits above the bar so a left/right press is
                    // acknowledged even while the controls are idle-hidden.
                    if (widget.fullscreen)
                      ValueListenableBuilder<_SeekHint?>(
                        valueListenable: _seekHint,
                        builder:
                            (BuildContext context, _SeekHint? hint, Widget? _) =>
                                hint == null
                                ? const SizedBox.shrink()
                                : _SeekCue(hint: hint),
                      ),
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
    // A bottom scrim instead of a solid black band: the picture fades into the
    // controls rather than being cut off by a bar, and nothing below is
    // repeated at 20px bold. The title stays as one dim line — after an
    // in-place episode switch it is the only confirmation of what is playing —
    // but it no longer competes with the picture.
    return Align(
      alignment: Alignment.bottomCenter,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              Color(0x00000000),
              Color(0x8C000000),
              Color(0xD6000000),
            ],
            stops: <double>[0, 0.5, 1],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            TvSpacing.lg,
            TvSpacing.xl + TvSpacing.sm,
            TvSpacing.lg,
            TvSpacing.sm,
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
                if (title != null && title.isNotEmpty) ...<Widget>[
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: TvPalette.onBackground.withValues(alpha: 0.72),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: TvSpacing.xs + 2),
                ],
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
                          // Fixed width + tabular figures: a ticking clock must
                          // not shuffle the bar every second.
                          SizedBox(
                            width: 58,
                            child: Text(
                              _formatTime(transport.position),
                              style: _timeStyle(strong: true),
                            ),
                          ),
                          const SizedBox(width: TvSpacing.sm + 2),
                          Expanded(
                            child: _ProgressBar(value: transport.fraction),
                          ),
                          const SizedBox(width: TvSpacing.sm + 2),
                          SizedBox(
                            width: 58,
                            child: Text(
                              _formatTime(transport.duration),
                              textAlign: TextAlign.right,
                              style: _timeStyle(strong: false),
                            ),
                          ),
                        ],
                      ),
                ),
                const SizedBox(height: TvSpacing.xs + 2),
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
                      // Speed lives in the controller and cycles on each OK;
                      // _notify() from the controller rebuilds this label, so
                      // the bar always shows the rate mpv actually applied.
                      _ControlText(
                        label: '${labels.speed} ${formatPlaybackSpeed(controller.speed)}',
                        onActivate: () {
                          _wake();
                          controller.cycleSpeed();
                        },
                      ),
                      if (widget.onToggleEpisodes != null)
                        _ControlText(
                          label: labels.episodes,
                          onActivate: () {
                            _wake();
                            widget.onToggleEpisodes!.call();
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

  /// Timeline caption. The position is the one the eye tracks, so it stays at
  /// full strength; the duration is reference information and sits quieter.
  TextStyle _timeStyle({required bool strong}) => TextStyle(
    color: TvPalette.onBackground.withValues(alpha: strong ? 0.95 : 0.55),
    fontSize: 15,
    fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );
}

/// One action in the bottom bar.
///
/// Drawn as a translucent pill that only materialises under the remote: over
/// live video a bare text label has no reliable contrast, and a permanent
/// button background turns the bar into a wall of boxes. The rim, the fill and
/// the colour change together, so the focused action is unmistakable from a
/// sofa without shouting when nothing is focused.
class _ControlText extends StatefulWidget {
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
  State<_ControlText> createState() => _ControlTextState();
}

class _ControlTextState extends State<_ControlText> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;
    return TvFocusable(
      focusNode: widget.focusNode,
      onActivate: widget.onActivate,
      // The pill below is the focus treatment; TvFocusable's rim would draw a
      // second, tighter outline on top of it.
      highlight: false,
      onFocusChanged: (bool focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        margin: const EdgeInsets.only(right: TvSpacing.xs),
        padding: const EdgeInsets.symmetric(
          horizontal: TvSpacing.md + 2,
          vertical: TvSpacing.sm + 1,
        ),
        decoration: BoxDecoration(
          color: _focused
              ? primary.withValues(alpha: 0.26)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: _focused ? primary : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Text(
          widget.label,
          style: TextStyle(
            color: _focused
                ? TvPalette.onBackground
                : TvPalette.onBackground.withValues(alpha: 0.9),
            fontSize: 17,
            fontWeight: _focused ? FontWeight.w700 : FontWeight.w600,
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

/// Timeline bar.
///
/// The unplayed remainder is an *outline*, not a grey fill: on a TV the bar
/// sits straight on top of moving video, and a translucent track disappears
/// into bright scenes while a solid one turns into a heavy grey slab. A hollow
/// capsule reads as a groove cut into the picture, and the filled part plus
/// the playhead give the two pieces of information that actually matter
/// (how far in, how much left).
class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.value});

  final double value;

  static const double _height = 10;
  static const double _stroke = 1;

  @override
  Widget build(BuildContext context) {
    final double radius = _height / 2;
    return SizedBox(
      height: _height,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: <Widget>[
          // Hollow capsule: outline only.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(radius),
                border: Border.all(
                  color: TvPalette.onBackground.withValues(alpha: 0.55),
                  width: _stroke,
                ),
                // A hair of shadow under the rim keeps the outline legible on
                // a bright or busy frame, where a 1px hairline alone
                // dissolves into the picture.
                boxShadow: const <BoxShadow>[
                  BoxShadow(color: Color(0x40000000), blurRadius: 6),
                ],
              ),
            ),
          ),
          // Played portion, inset so it never touches the outline.
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: _stroke + 1,
              vertical: _stroke + 1,
            ),
            child: FractionallySizedBox(
              widthFactor: value.clamp(0.0, 1.0),
              heightFactor: 1,
              alignment: Alignment.centerLeft,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: const ColoredBox(color: TvPalette.primary),
              ),
            ),
          ),
          // Playhead sits on the outline so the exact position stays readable
          // even when the filled sliver is only a few pixels wide. Capped to
          // the bar height: a taller dot would be clipped by the Stack.
          Align(
            alignment: Alignment(value.clamp(0.0, 1.0) * 2 - 1, 0),
            child: Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: TvPalette.primary,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xE6000000)),
              ),
            ),
          ),
        ],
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

/// One on-picture seek acknowledgment. Pure data so the widget stays stateless.
@immutable
class _SeekHint {
  const _SeekHint({required this.forward, required this.label});

  final bool forward;
  final String label;
}

/// Brief, non-focusable cue in the upper-middle of the picture.
///
/// A D-pad seek is invisible on a static frame and the timeline is small from a
/// sofa; a large arrow + label confirms the key landed. IgnorePointer keeps it
/// from ever becoming a focus target of its own.
class _SeekCue extends StatelessWidget {
  const _SeekCue({required this.hint});

  final _SeekHint hint;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Align(
        alignment: const Alignment(0, -0.35),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0xB3000000),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: TvPalette.primary.withValues(alpha: 0.6),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: TvSpacing.lg,
              vertical: TvSpacing.sm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  hint.forward
                      ? Icons.fast_forward_rounded
                      : Icons.fast_rewind_rounded,
                  size: 30,
                  color: TvPalette.primary,
                ),
                const SizedBox(width: TvSpacing.sm),
                Text(
                  hint.label,
                  style: const TextStyle(
                    color: TvPalette.onBackground,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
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
