library;

import 'package:flutter/material.dart';
import 'package:pili_tv_core/pili_tv_core.dart';

import 'network_image.dart';

/// Plain data object backing a [TvVideoCard].
class TvVideoCardData {
  const TvVideoCardData({
    required this.title,
    required this.subtitle,
    required this.coverUrl,
    this.badge,
    this.viewCount = 0,
    this.danmakuCount = 0,
    this.durationSeconds = 0,
  });

  final String title;
  final String subtitle;
  final String coverUrl;
  final String? badge;
  final int viewCount;
  final int danmakuCount;
  final int durationSeconds;
}

/// A 16:9 video tile sized for a 10-foot UI.
///
/// Focus rim, scale and glow are intentionally left to the enclosing
/// `TvFocusable`; this widget only supplies layout and visuals.
class TvVideoCard extends StatelessWidget {
  const TvVideoCard({required this.data, this.onTap, super.key});

  final TvVideoCardData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: TvPalette.surface,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // The cover absorbs whatever height the tile has left, so the
            // card always fills its grid cell edge to edge.
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  TvNetworkImage(data.coverUrl),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0x99000000)],
                        stops: [0.55, 1],
                      ),
                    ),
                  ),
                  if (data.badge != null && data.badge!.isNotEmpty)
                    Positioned(
                      left: TvSpacing.sm,
                      top: TvSpacing.sm,
                      child: _Pill(
                        color: TvPalette.primary,
                        child: Text(
                          data.badge!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  if (data.durationSeconds > 0)
                    Positioned(
                      right: TvSpacing.sm,
                      bottom: TvSpacing.sm,
                      child: _Pill(
                        color: const Color(0xCC000000),
                        child: Text(
                          _formatDuration(data.durationSeconds),
                          style: textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Fixed-height text block keeps covers aligned across a row.
            Padding(
              padding: const EdgeInsets.fromLTRB(
                TvSpacing.sm + 2,
                TvSpacing.xs + 2,
                TvSpacing.sm + 2,
                TvSpacing.sm + 2,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: _titleLineHeight * 2,
                    child: Text(
                      data.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        color: TvPalette.onBackground,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                  ),
                  Text(
                    data.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: TvPalette.onBackgroundMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      if (data.viewCount > 0)
                        Text(
                          t.video.views(count: data.viewCount),
                          style: textTheme.labelSmall?.copyWith(
                            color: TvPalette.onBackgroundMuted,
                          ),
                        ),
                      if (data.viewCount > 0 && data.danmakuCount > 0)
                        const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: TvSpacing.xs,
                          ),
                          child: Icon(
                            Icons.circle,
                            size: 4,
                            color: TvPalette.onBackgroundMuted,
                          ),
                        ),
                      if (data.danmakuCount > 0)
                        Expanded(
                          child: Text(
                            t.video.danmaku(count: data.danmakuCount),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.labelSmall?.copyWith(
                              color: TvPalette.onBackgroundMuted,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Rendered height of one title line at 18px / height 1.3.
const double _titleLineHeight = 18 * 1.3;

class _Pill extends StatelessWidget {
  const _Pill({required this.color, required this.child});

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(6),
    ),
    child: child,
  );
}

String _formatDuration(int totalSeconds) {
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;
  final twoDigits = (int value) => value.toString().padLeft(2, '0');
  return hours > 0
      ? '$hours:${twoDigits(minutes)}:${twoDigits(seconds)}'
      : '$minutes:${twoDigits(seconds)}';
}
