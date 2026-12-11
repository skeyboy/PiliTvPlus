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
///
/// The same widget renders both the inline and the fullscreen presentation;
/// only the corner radius and the fullscreen action differ, so the platform
/// texture is never rebuilt when the presentation changes.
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
    this.fullscreen = false,
    this.onToggleFullscreen,
    this.primaryFocusNode,
    super.key,
  });

  final TvPlaybackController controller;

  /// Shown behind the video until the first frame is available.
  final String posterUrl;

  final bool fullscreen;
  final VoidCallback? onToggleFullscreen;

  /// Owns focus for the whole surface, so a caller can hand it focus when the
  /// player appears or when fullscreen is toggled. When `null`, an internal
  /// node is created.
  final FocusNode? primaryFocusNode;

  @override
  State<TvVideoPlayer> createState() => _TvVideoPlayerState();
}

class _TvVideoPlayerState extends State<TvVideoPlayer> {
  FocusNode? _ownedNode;

  TvPlayerLabels get _labels => TvPlayerLabels.ofLocale();

  FocusNode get _surfaceNode => widget.primaryFocusNode ?? _ownedNode!;

  /// Shorthand so the render helpers below read like the previous stateless
  /// version; the state owns the widget, not the other way round.
  TvPlaybackController get controller => widget.controller;
  String get posterUrl => widget.posterUrl;
  bool get fullscreen => widget.fullscreen;
  VoidCallback? get onToggleFullscreen => widget.onToggleFullscreen;

  @override
  void initState() {
    super.initState();
    if (widget.primaryFocusNode == null) {
      _ownedNode = FocusNode(debugLabel: 'TvVideoPlayer');
    }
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
  }

  @override
  void dispose() {
    _ownedNode?.dispose();
    super.dispose();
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

  @override
  Widget build(BuildContext context) {
    final TvPlaybackController controller = widget.controller;
    return Focus(
      focusNode: _surfaceNode,
      onKeyEvent: (FocusNode node, KeyEvent event) {
        // Only the surface itself consumes confirm; a focused child control has
        // already handled its own key by the time the event bubbles here.
        if (!node.hasFocus || !isTvConfirmKey(event.logicalKey)) {
          return KeyEventResult.ignored;
        }
        if (event is KeyDownEvent) _activateSurface();
        return KeyEventResult.handled;
      },
      child: Stack(
        // The focus rim and its glow are painted outside the video bounds, so
        // the stack itself must not clip. The rounded clip lives on the content
        // below instead.
        clipBehavior: Clip.none,
        children: <Widget>[
          GestureDetector(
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
                        if (controller.isReady) _buildControls(),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          // Repaint when the focus ring appears; the node is the notifier.
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _surfaceNode,
              builder: (BuildContext context, Widget? _) => _buildFocusRing(),
            ),
          ),
        ],
      ),
    );
  }

  /// Corner radius of the preview; fullscreen is square.
  double get _radius => widget.fullscreen ? 0 : 14;

  /// Focus treatment for the whole surface: a thick rim plus a soft glow.
  ///
  /// Both are drawn as an overlay outside the video bounds rather than by
  /// scaling the surface, because scaling the platform texture would crop the
  /// picture on the very element the user is about to watch.
  Widget _buildFocusRing() {
    final bool focused = _surfaceNode.hasFocus;
    final Color primary = Theme.of(context).colorScheme.primary;
    return IgnorePointer(
      child: AnimatedOpacity(
        opacity: focused ? 1 : 0,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_radius),
            border: Border.all(color: primary, width: 4),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: primary.withValues(alpha: 0.45),
                blurRadius: 22,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }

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
    return Align(
      alignment: Alignment.bottomCenter,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[Color(0x00000000), Color(0xCC000000)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            TvSpacing.md,
            TvSpacing.lg,
            TvSpacing.md,
            TvSpacing.sm,
          ),
          child: Row(
            children: <Widget>[
              // No shared focus node here: the whole surface owns focus and
              // handles play/pause itself. This button is a pointer-friendly
              // duplicate that traversal can still reach with the D-pad.
              _PlayerAction(
                icon: controller.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                semanticLabel: controller.isPlaying
                    ? labels.pause
                    : labels.play,
                onActivate: controller.togglePlay,
              ),
              const SizedBox(width: TvSpacing.xs),
              _PlayerAction(
                icon: Icons.replay_10_rounded,
                semanticLabel: labels.back10,
                onActivate: () =>
                    controller.seekBy(const Duration(seconds: -10)),
              ),
              const SizedBox(width: TvSpacing.xs),
              _PlayerAction(
                icon: Icons.forward_10_rounded,
                semanticLabel: labels.forward10,
                onActivate: () =>
                    controller.seekBy(const Duration(seconds: 10)),
              ),
              const SizedBox(width: TvSpacing.md),
              // Timeline only: the platform republishes a position roughly
              // twice a second, and neither the video surface nor the action
              // buttons should rebuild for it.
              Expanded(
                child: ValueListenableBuilder<TvPlaybackProgress>(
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
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFeatures: <FontFeature>[
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ),
                ),
              ),
              if (onToggleFullscreen != null) ...<Widget>[
                const SizedBox(width: TvSpacing.md),
                _PlayerAction(
                  icon: fullscreen
                      ? Icons.fullscreen_exit_rounded
                      : Icons.fullscreen_rounded,
                  semanticLabel: fullscreen
                      ? labels.exitFullscreen
                      : labels.fullscreen,
                  onActivate: onToggleFullscreen!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Round, focusable control used across the whole bar.
class _PlayerAction extends StatelessWidget {
  const _PlayerAction({
    required this.icon,
    required this.semanticLabel,
    required this.onActivate,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onActivate;

  @override
  Widget build(BuildContext context) {
    return TvFocusable(
      onActivate: onActivate,
      child: Container(
        width: 46,
        height: 46,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0x59000000),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 26, color: TvPalette.onBackground),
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
