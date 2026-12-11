import 'package:flutter/material.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';
import 'package:video_player/video_player.dart';

import 'playback_controller.dart';
import 'player_labels.dart';

/// Video surface plus a TV-focusable control bar.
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
class TvVideoPlayer extends StatelessWidget {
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

  /// Focus node for the play/pause button, so a caller can hand it focus when
  /// the player appears or when fullscreen is toggled.
  final FocusNode? primaryFocusNode;

  TvPlayerLabels get _labels => TvPlayerLabels.ofLocale();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(fullscreen ? 0 : 14),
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
    );
  }

  Widget _buildSurface() {
    final VideoPlayerController? video = controller.video;
    if (video == null || !video.value.isInitialized) {
      return Stack(
        fit: StackFit.expand,
        children: <Widget>[
          TvNetworkImage(posterUrl),
          const ColoredBox(color: Color(0x99000000)),
        ],
      );
    }
    return Center(
      child: AspectRatio(
        aspectRatio: video.value.aspectRatio,
        child: VideoPlayer(video),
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
            size: 44,
            color: TvPalette.onBackgroundMuted,
          ),
          const SizedBox(height: TvSpacing.sm),
          Text(
            _labels.failed,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: TvSpacing.md),
          TvFocusable(
            onActivate: controller.retry,
            child: _PlayerPill(label: _labels.retry, icon: Icons.refresh_rounded),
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
              _PlayerAction(
                focusNode: primaryFocusNode,
                icon: controller.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                semanticLabel: controller.isPlaying ? labels.pause : labels.play,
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
    this.focusNode,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onActivate;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return TvFocusable(
      focusNode: focusNode,
      onActivate: onActivate,
      child: Container(
        width: 42,
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0x59000000),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 24, color: TvPalette.onBackground),
      ),
    );
  }
}

/// Non-focusable pill used for the failure retry affordance.
class _PlayerPill extends StatelessWidget {
  const _PlayerPill({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: TvSpacing.md,
        vertical: TvSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: TvPalette.outline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 20, color: TvPalette.onBackground),
          const SizedBox(width: TvSpacing.xs),
          Text(
            label,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 15,
              fontWeight: FontWeight.w600,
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
            const Positioned.fill(
              child: ColoredBox(color: Color(0x4DFFFFFF)),
            ),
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
