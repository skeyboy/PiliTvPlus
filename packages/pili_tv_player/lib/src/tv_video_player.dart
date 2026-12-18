import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

import 'danmaku_overlay.dart';
import 'playback_controller.dart';
import 'player_labels.dart';
import 'seek_repeat.dart';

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
/// The controls follow the reference TV treatment: one dock pinned to the
/// bottom of the picture. Inside it a thin timeline sits at the top edge of the
/// dock, with the title/episode row above it and a compact icon row below
/// (play/pause, speed, fullscreen, back). Seeking is deliberately not a button
/// and a short left/right press never moves the timeline: only holding either
/// key starts the ten-second repeat seek. [title] and the episode entry share
/// the row above the timeline so the picture can run edge-to-edge without
/// competing with a separate header.
///
/// Two presentations, one widget so the platform texture is never rebuilt:
/// * Inline preview: the picture is completely clean — no control bar, no
///   corner button. Two OK presses in quick succession expand it to fullscreen
///   ([_doubleConfirmWindow]); one OK is play/pause.
/// * Fullscreen: the icon control bar is shown, then auto-hidden after a short
///   idle period (like flutter_hongguo). Any remote activity brings it back.
///   When it appears on its own the remote lands on the episode entry, or —
///   with no season — stays on the picture so OK keeps its play/pause meaning;
///   only an explicit ArrowDown/ArrowUp moves the remote into the action row.
///   Only holding left/right seeks, at a TV-friendly interval. While paused,
///   a large non-focusable play glyph in the centre of the picture is a pure
///   status cue; play/pause stays on the surface's OK key.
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
    this.onNavigateDown,
    this.onToggleEpisodes,
    this.onToggleQuality,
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

  /// Optional handler for ArrowDown while the inline surface owns the remote.
  ///
  /// The preview's meta strip and description are deliberately not focusable,
  /// so a downward press would otherwise fall through Flutter's geometric
  /// traversal and land nowhere. The detail page uses this to hand the remote
  /// to its tab rail; `null` leaves the key unhandled.
  final VoidCallback? onNavigateDown;

  /// When set (fullscreen only), an "Episodes" control and the remote's Menu
  /// key toggle the host's episode sheet. Null hides both so videos without a
  /// season never offer an empty menu.
  final VoidCallback? onToggleEpisodes;

  /// When set (fullscreen only), a "Quality" control in the bottom action row
  /// opens the host's quality sheet and the remote's Info key toggles it too.
  /// Null hides both — the player always has at least one progressive tier, so
  /// the detail page supplies this whenever playback is available.
  final VoidCallback? onToggleQuality;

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

  /// Step for each repeated seek while ArrowLeft / ArrowRight is held.
  ///
  /// TV remotes have no scrubber to grab, so a long left/right press is the
  /// primary seek gesture. A short press never changes the playback position.
  static const Duration _seekStep = Duration(seconds: 10);

  /// How long the on-picture seek hint stays up after a long-press seek step.
  static const Duration _seekHintDuration = Duration(milliseconds: 900);

  /// Holding a direction key waits this long before continuous seeking starts.
  static const Duration _seekRepeatDelay = Duration(milliseconds: 450);

  /// Continuous seek cadence. Slower than Android's raw key-repeat rate so a
  /// long press crosses a useful span of the episode without racing to its end.
  static const Duration _seekRepeatInterval = Duration(milliseconds: 300);

  FocusNode? _ownedNode;
  Timer? _idleTimer;
  Timer? _seekHintTimer;

  /// Hold-to-seek scheduler. Extracted so its delay-then-repeat contract can
  /// be unit-tested without pumping a player; the guard (fullscreen / ready /
  /// overlay) stays here in the callback because it depends on widget state.
  late final TvSeekRepeat _seekRepeat = TvSeekRepeat(
    delay: _seekRepeatDelay,
    interval: _seekRepeatInterval,
    onSeek: _repeatSeekStep,
  );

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

  /// Episode entry in the bottom action row, beside the quality control. It
  /// is the preferred landing spot when controls appear because switching
  /// parts is the most common fullscreen TV action after seeking.
  final FocusNode _episodeControlNode = FocusNode(
    debugLabel: 'TvVideoPlayer-episodes',
  );

  /// First action in the bottom row (the speed button) — the landing spot when
  /// the user deliberately moves the remote into the bar on a video that has
  /// no season.
  final FocusNode _firstControlNode = FocusNode(
    debugLabel: 'TvVideoPlayer-control-0',
  );

  /// Quality button in the bottom row, so closing the quality sheet can return
  /// the remote to the exact control that opened it.
  final FocusNode _qualityControlNode = FocusNode(
    debugLabel: 'TvVideoPlayer-quality',
  );

  /// Fullscreen control bar visibility. Inline never uses the full bar, so
  /// this only matters when [TvVideoPlayer.fullscreen] is true.
  bool _controlsVisible = true;

  /// Set when controls are revealed, consumed once they are laid out. Keeping
  /// this pending across the loading → ready transition avoids requesting focus
  /// on a node that has not been attached yet.
  bool _focusEntryWhenControlsReady = false;

  /// Set by ArrowDown/ArrowUp so the reveal post-frame lands focus in the
  /// action row instead of the default entry spot. Separates "the user wants
  /// to drive the buttons" from "controls appeared on their own".
  bool _enterRowOnReveal = false;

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
    _focusEntryWhenControlsReady = widget.fullscreen;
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
      // window; leaving it cancels any pending hide and seek gesture.
      _cancelSeekRepeat();
      _controlsVisible = true;
      _focusEntryWhenControlsReady = widget.fullscreen;
      _startIdle();
    }
    if (widget.overlayOpen && !oldWidget.overlayOpen) {
      // The episode sheet owns the remote while it is open. A key held as it
      // opened must not keep seeking behind the modal list.
      _cancelSeekRepeat();
      _focusEntryWhenControlsReady = false;
      _enterRowOnReveal = false;
    }
  }

  @override
  void dispose() {
    _idleTimer?.cancel();
    _confirmTimer?.cancel();
    _seekHintTimer?.cancel();
    _cancelSeekRepeat();
    _seekHint.dispose();
    _ownedNode?.dispose();
    _controlsGroupNode.dispose();
    _episodeControlNode.dispose();
    _firstControlNode.dispose();
    _qualityControlNode.dispose();
    super.dispose();
  }

  /// Seeks by one [_seekStep] and shows a short on-picture cue.
  ///
  /// Only called while the picture itself owns the remote (see the ArrowLeft /
  /// ArrowRight branch in [build]) so it never steals a left/right press that
  /// is moving focus between control-bar buttons.
  void _seekOnPicture(bool forward) {
    _wake();
    if (!controller.isReady || widget.overlayOpen) return;
    controller.seekBy(forward ? _seekStep : -_seekStep);
    _seekHint.value = _SeekHint(
      forward: forward,
      label: forward ? _labels.seekForwardHint : _labels.seekBackHint,
    );
    _seekHintTimer?.cancel();
    _seekHintTimer = Timer(_seekHintDuration, () {
      if (!mounted) return;
      _seekHint.value = null;
    });
  }

  /// Arms the hold-to-seek scheduler. Nothing seeks until its delay elapses.
  void _startSeekRepeat(bool forward) => _seekRepeat.start(forward);

  /// One repeat tick. The widget-state guard lives here rather than in
  /// [TvSeekRepeat] so that class stays a pure, unit-testable timer; a failed
  /// guard tears down the whole gesture.
  void _repeatSeekStep(bool forward) {
    if (!mounted ||
        !widget.fullscreen ||
        widget.overlayOpen ||
        !controller.isReady) {
      _seekRepeat.cancel();
      return;
    }
    _seekOnPicture(forward);
  }

  void _cancelSeekRepeat() => _seekRepeat.cancel();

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
      // The remote is on a bottom-row action: hiding the bar would lose the
      // user's place and focus ring. The episode entry is different — controls
      // focus it automatically on every reveal, so it must still yield to the
      // idle timeout or the bar would never disappear on its own.
      if (_controlsGroupNode.hasFocus && !_episodeControlNode.hasFocus) {
        _startIdle();
        return;
      }
      setState(() => _controlsVisible = false);
      _focusEntryWhenControlsReady = false;
      // The bar's buttons are gone: hand the remote back to the surface so a
      // direction key can wake the controls again.
      if (_surfaceNode.context != null) _surfaceNode.requestFocus();
    });
  }

  /// Default landing spot when controls appear on their own (entering
  /// fullscreen, idle-wake, loading → ready).
  ///
  /// Season → episode entry, the most common fullscreen action after seeking.
  /// Without one, the remote stays on the picture: OK must remain play/pause.
  /// Parking it on the speed button would make a pause attempt change speed.
  void _focusEntryControl() {
    if (widget.onToggleEpisodes != null) {
      if (_episodeControlNode.context != null) {
        _episodeControlNode.requestFocus();
      }
      return;
    }
    _focusSurface();
  }

  /// Landing spot when the user deliberately enters the bar with ↓/↑.
  ///
  /// Season → episode entry; otherwise the first bottom-row action (speed).
  /// Reaching the row by an explicit key press is exactly when the speed and
  /// fullscreen actions should be focusable.
  void _focusRowControl() {
    final FocusNode target = widget.onToggleEpisodes != null
        ? _episodeControlNode
        : _firstControlNode;
    if (target.context == null) return;
    target.requestFocus();
  }

  /// Up from any bottom-row action: there is no focusable dock above the row
  /// any more (the episode entry moved into it), so the picture is next.
  void _focusAboveBottomRow() => _focusSurface();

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
    final bool revealed = !_controlsVisible;
    if (revealed && mounted) {
      setState(() => _controlsVisible = true);
      _focusEntryWhenControlsReady = true;
    }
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
      onFocusChange: (bool focused) {
        // Moving between controls keeps hasFocus true; only leaving the whole
        // player cancels a seek that is still waiting for its repeat delay.
        if (!focused) _cancelSeekRepeat();
      },
      onKeyEvent: (FocusNode node, KeyEvent event) {
        final LogicalKeyboardKey key = event.logicalKey;
        final bool keyDown = event is KeyDownEvent;
        final bool keyRepeat = event is KeyRepeatEvent;
        final bool seekKey = _isSeekKey(key);

        // Any remote activity reveals the idle-hidden controls and restarts the
        // countdown. Repeats count too, so holding a direction key never lets
        // the bar disappear midway through a seek.
        if (widget.fullscreen &&
            (keyDown || keyRepeat) &&
            node.hasFocus &&
            _isRemoteActivity(key)) {
          _wake();
        }

        if (event is KeyUpEvent && seekKey && _seekRepeat.isActive) {
          _cancelSeekRepeat();
          return KeyEventResult.handled;
        }

        // The picture covers its whole pane, so Flutter's geometric traversal
        // finds no sibling "below"/"to the right" of it — everything the remote
        // can reach lives *inside* this rectangle. Hand focus over by node
        // instead of relying on the default policy.
        if (keyDown || keyRepeat) {
          if (keyDown && !seekKey) _cancelSeekRepeat();

          // Menu is handled before the focus check: while the control bar owns
          // the remote the surface itself is not the focused node, and the key
          // still has to work from there (it is the only way back out of the
          // sheet when the user opened it from a control).
          if (keyDown &&
              widget.fullscreen &&
              key == LogicalKeyboardKey.contextMenu &&
              widget.onToggleEpisodes != null) {
            widget.onToggleEpisodes!.call();
            return KeyEventResult.handled;
          }

          final bool surfaceOwnsRemote =
              FocusManager.instance.primaryFocus == _surfaceNode;
          if (widget.fullscreen &&
              seekKey &&
              controller.isReady &&
              !widget.overlayOpen) {
            if (surfaceOwnsRemote) {
              if (keyDown) {
                // A tap does nothing. Only crossing the hold delay starts the
                // first ten-second jump; raw OS key-repeat never seeks directly.
                _startSeekRepeat(key == LogicalKeyboardKey.arrowRight);
              }
              return KeyEventResult.handled;
            }
            if (keyDown) {
              // On a control, preserve normal short-press focus traversal but
              // arm the same long-press seek. This is what lets the auto-focused
              // episode entry seek without first sending the remote to a button.
              _startSeekRepeat(key == LogicalKeyboardKey.arrowRight);
            } else if (keyRepeat) {
              return KeyEventResult.handled;
            }
          }

          // Only primaryFocus tells the picture apart from a focused child
          // control; node.hasFocus is true for both.
          if (surfaceOwnsRemote) {
            if (widget.fullscreen) {
              if (key == LogicalKeyboardKey.arrowDown ||
                  key == LogicalKeyboardKey.arrowUp) {
                final bool wasVisible = _controlsVisible;
                _wake();
                if (controller.isReady && _controlsVisible) {
                  // An explicit ↓/↑ means "take the remote into the bar".
                  // If this key just revealed the bar, its buttons are not
                  // mounted yet — hand the intent to the reveal post-frame.
                  // Otherwise focus straight away and leave no stale flag.
                  if (!wasVisible) _enterRowOnReveal = true;
                  _focusRowControl();
                }
                return KeyEventResult.handled;
              }
            } else if (keyDown) {
              // The inline preview is its own pane. Neither edge may leak the
              // remote into the non-focusable meta strip / page chrome: Right
              // and Down hand it to the host pane explicitly, Up is a stop.
              final VoidCallback? right = widget.onNavigateRight;
              if (key == LogicalKeyboardKey.arrowRight && right != null) {
                right();
                return KeyEventResult.handled;
              }
              if (key == LogicalKeyboardKey.arrowDown) {
                widget.onNavigateDown?.call();
                return KeyEventResult.handled;
              }
              if (key == LogicalKeyboardKey.arrowUp) {
                return KeyEventResult.handled;
              }
            }
          }
        }
        // Only the surface itself consumes confirm; a focused child control has
        // already handled its own key by the time the event bubbles here. Use
        // primaryFocus for the same reason as the D-pad branch above.
        if (FocusManager.instance.primaryFocus != _surfaceNode ||
            !isTvConfirmKey(key)) {
          return KeyEventResult.ignored;
        }
        if (keyDown) _confirmSurface();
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
                if (widget.fullscreen &&
                    controller.isReady &&
                    _controlsVisible &&
                    _focusEntryWhenControlsReady) {
                  _focusEntryWhenControlsReady = false;
                  // Consume both flags in the same frame so a reveal that came
                  // from an explicit ↓/↑ lands in the row, while an automatic
                  // one uses the default entry spot.
                  final bool enterRow = _enterRowOnReveal;
                  _enterRowOnReveal = false;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted ||
                        !widget.fullscreen ||
                        widget.overlayOpen ||
                        !_controlsVisible) {
                      return;
                    }
                    if (enterRow) {
                      _focusRowControl();
                    } else {
                      _focusEntryControl();
                    }
                  });
                }
                return Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    RepaintBoundary(child: _buildSurface()),
                    // Paused-state cue: a large play glyph dead-centre so a
                    // sofa viewer can tell "paused" at a glance. Independent of
                    // the idle-hidden bar and kept out of the focus chain —
                    // pausing is a state, not another actionable control.
                    if (widget.fullscreen) _buildPausedIndicator(),
                    if (controller.status == TvPlaybackStatus.loading)
                      _buildLoading(),
                    if (controller.status == TvPlaybackStatus.failed)
                      _buildFailure(),
                    // Inline keeps the picture completely clean (two OKs
                    // expand it); fullscreen shows the icon bar, auto-hidden
                    // after idle.
                    if (controller.isReady &&
                        widget.fullscreen &&
                        _controlsVisible)
                      _buildControls(),
                    // Seek cue sits above the bar so a completed long-press
                    // step is acknowledged even while controls are idle-hidden.
                    if (widget.fullscreen)
                      ValueListenableBuilder<_SeekHint?>(
                        valueListenable: _seekHint,
                        builder:
                            (
                              BuildContext context,
                              _SeekHint? hint,
                              Widget? _,
                            ) => hint == null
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
              // Danmaku sits inside the video's own aspect box, so a 4:3
              // source never gets comments painted over its pillarbox.
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  Video(
                    controller: controller.videoController,
                    // Our own remote-driven bar; media_kit's controls are
                    // touch-first and would fight the focus system for keys.
                    controls: _noControls,
                    fit: BoxFit.contain,
                    fill: const Color(0xFF000000),
                  ),
                  if (controller.danmakuEnabled)
                    ValueListenableBuilder<List<TvDanmakuMessage>>(
                      valueListenable: controller.danmakuMessages,
                      builder:
                          (
                            BuildContext context,
                            List<TvDanmakuMessage> messages,
                            Widget? _,
                          ) => messages.isEmpty
                          ? const SizedBox.shrink()
                          : TvDanmakuOverlay(
                              messages: messages,
                              transport: controller.transport,
                              playing: controller.isPlaying,
                            ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// Fullscreen-only pause cue in the centre of the picture.
  ///
  /// Always mounted (so it can cross-fade) but visible only while a ready
  /// session is paused and no sheet owns the screen. It is a *status* glyph,
  /// not a second play button: IgnorePointer keeps the remote on the surface
  /// (OK still toggles play) and the real focusable action stays in the dock.
  Widget _buildPausedIndicator() {
    final bool paused =
        controller.isReady && !controller.isPlaying && !widget.overlayOpen;
    return IgnorePointer(
      child: AnimatedOpacity(
        opacity: paused ? 1 : 0,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0x99000000),
              shape: BoxShape.circle,
              border: Border.all(
                color: TvPalette.onBackground.withValues(alpha: 0.28),
                width: 1.5,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(TvSpacing.lg + 2),
              child: Icon(
                Icons.play_arrow_rounded,
                size: 64,
                color: TvPalette.onBackground.withValues(alpha: 0.94),
              ),
            ),
          ),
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
    final bool hasEpisodes = widget.onToggleEpisodes != null;

    // Reference-style landscape controls: ONE dock pinned to the bottom of the
    // picture. Within it the title sits above a thin timeline, and the icon
    // action row sits below — the timeline is the top edge of the *dock*, never
    // the top of the screen. Keeping everything in a single scrim leaves the
    // picture unobstructed and stops the bar from splitting in two.
    return Focus(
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
      child: Align(
        alignment: Alignment.bottomCenter,
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: <Color>[
                Color(0x00000000),
                Color(0x8C000000),
                Color(0xE6000000),
              ],
              stops: <double>[0, 0.5, 1],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              TvSpacing.lg,
              TvSpacing.xl + TvSpacing.sm,
              TvSpacing.lg,
              TvSpacing.md,
            ),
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
                      color: TvPalette.onBackground.withValues(alpha: 0.78),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: TvSpacing.xs),
                ],
                // Only the timeline listens to position ticks; the video
                // surface and action row do not rebuild for them.
                ValueListenableBuilder<TvPlaybackProgress>(
                  valueListenable: controller.transport,
                  builder:
                      (
                        BuildContext context,
                        TvPlaybackProgress transport,
                        Widget? _,
                      ) => _ProgressBar(value: transport.fraction),
                ),
                const SizedBox(height: TvSpacing.sm + 2),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: ValueListenableBuilder<TvPlaybackProgress>(
                          valueListenable: controller.transport,
                          builder:
                              (
                                BuildContext context,
                                TvPlaybackProgress transport,
                                Widget? _,
                              ) => Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    _formatTime(transport.position),
                                    style: _timeStyle(strong: true),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _formatTime(transport.duration),
                                    style: _timeStyle(strong: false),
                                  ),
                                ],
                              ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            _ControlButton(
                              label: formatPlaybackSpeed(controller.speed),
                              semanticLabel: labels.speed,
                              focusNode: _firstControlNode,
                              onMoveUp: _focusAboveBottomRow,
                              onMoveDown: _focusSurface,
                              onActivate: () {
                                _wake();
                                controller.cycleSpeed();
                              },
                            ),
                            if (widget.onToggleQuality != null)
                              _ControlButton(
                                label: formatPlaybackQuality(
                                  controller.quality,
                                ),
                                semanticLabel: labels.quality,
                                focusNode: _qualityControlNode,
                                onMoveUp: _focusAboveBottomRow,
                                onMoveDown: _focusSurface,
                                onActivate: () {
                                  _wake();
                                  widget.onToggleQuality!.call();
                                },
                              ),
                            _ControlButton(
                              icon: controller.danmakuEnabled
                                  ? Icons.subtitles_rounded
                                  : Icons.subtitles_off_rounded,
                              semanticLabel: controller.danmakuEnabled
                                  ? labels.danmakuOn
                                  : labels.danmakuOff,
                              onMoveUp: _focusAboveBottomRow,
                              onMoveDown: _focusSurface,
                              onActivate: () {
                                _wake();
                                controller.toggleDanmaku();
                              },
                            ),
                            if (hasEpisodes)
                              _ControlButton(
                                icon: Icons.playlist_play_rounded,
                                semanticLabel: labels.episodes,
                                focusNode: _episodeControlNode,
                                onMoveUp: _focusAboveBottomRow,
                                onMoveDown: _focusSurface,
                                onActivate: () {
                                  _wake();
                                  widget.onToggleEpisodes!.call();
                                },
                              ),
                            if (onToggleFullscreen != null)
                              _ControlButton(
                                icon: fullscreen
                                    ? Icons.fullscreen_exit_rounded
                                    : Icons.fullscreen_rounded,
                                semanticLabel: fullscreen
                                    ? labels.exitFullscreen
                                    : labels.fullscreen,
                                onMoveUp: _focusAboveBottomRow,
                                onMoveDown: _focusSurface,
                                onActivate: onToggleFullscreen!,
                              ),
                            if (onExit != null)
                              _ControlButton(
                                icon: Icons.arrow_back_rounded,
                                semanticLabel: labels.back,
                                onMoveUp: _focusAboveBottomRow,
                                onMoveDown: _focusSurface,
                                onActivate: onExit!,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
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
    color: TvPalette.onBackground.withValues(alpha: strong ? 0.95 : 0.58),
    fontSize: strong ? 17 : 13,
    fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
    fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
  );
}

/// One compact icon/text action in the reference-style control bar.
///
/// The focused state is a soft fill plus the standard TV rim/glow; unfocused
/// icons stay bare so the bar does not turn into a row of permanent boxes.
class _ControlButton extends StatefulWidget {
  const _ControlButton({
    required this.onActivate,
    required this.semanticLabel,
    this.icon,
    this.label,
    this.focusNode,
    this.onMoveUp,
    this.onMoveDown,
  }) : assert(icon != null || label != null);

  final VoidCallback onActivate;
  final String semanticLabel;
  final IconData? icon;
  final String? label;

  /// Supplied for the episode entry, the first bottom-row action and the
  /// quality control, so the surface can land the remote without leaning on
  /// geometric traversal.
  final FocusNode? focusNode;

  /// Explicit vertical exits. Geometric traversal across the dock is
  /// unreliable (the controls sit in a Stack above the video surface), so the
  /// vertical loop between picture and action row is wired by node.
  /// Left/right stay untouched: they are the seek gesture.
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;

  @override
  State<_ControlButton> createState() => _ControlButtonState();
}

class _ControlButtonState extends State<_ControlButton> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;
    final Color foreground = _focused
        ? TvPalette.primary
        : TvPalette.onBackground.withValues(alpha: 0.92);
    Widget control = TvFocusable(
      focusNode: widget.focusNode,
      onActivate: widget.onActivate,
      focusScale: 1.1,
      rimWidth: 2,
      rimRadius: 12,
      glowRadius: 12,
      glowOpacity: 0.16,
      revealOnFocus: false,
      onFocusChanged: (bool focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(
          horizontal: widget.label != null ? TvSpacing.md : TvSpacing.sm + 2,
          vertical: TvSpacing.sm + 2,
        ),
        decoration: BoxDecoration(
          color: _focused
              ? primary.withValues(alpha: 0.18)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: widget.icon != null
            ? Icon(widget.icon, size: 26, color: foreground)
            : Text(
                widget.label!,
                style: TextStyle(
                  color: foreground,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const <FontFeature>[
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
      ),
    );

    if (widget.onMoveUp != null || widget.onMoveDown != null) {
      control = Focus(
        // Never a focus target itself; it only translates vertical keys from
        // the wrapped button into explicit node moves.
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (_, KeyEvent event) {
          if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
            return KeyEventResult.ignored;
          }
          if (event.logicalKey == LogicalKeyboardKey.arrowUp &&
              widget.onMoveUp != null) {
            widget.onMoveUp!();
            return KeyEventResult.handled;
          }
          if (event.logicalKey == LogicalKeyboardKey.arrowDown &&
              widget.onMoveDown != null) {
            widget.onMoveDown!();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: control,
      );
    }

    return Semantics(label: widget.semanticLabel, button: true, child: control);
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

  static const double _height = 8;
  static const double _stroke = 1;

  @override
  Widget build(BuildContext context) {
    final double radius = _height / 2;
    return SizedBox(
      height: _height,
      child: Stack(
        clipBehavior: Clip.none,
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
    _isSeekKey(key) ||
    key == LogicalKeyboardKey.arrowUp ||
    key == LogicalKeyboardKey.arrowDown ||
    isTvConfirmKey(key);

/// Left/right are the TV seek gesture; the repeat delay is owned by the player
/// so raw OS key-repeat speed never controls how far a long press travels.
bool _isSeekKey(LogicalKeyboardKey key) =>
    key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.arrowRight;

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
            border: Border.all(color: TvPalette.primary.withValues(alpha: 0.6)),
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
