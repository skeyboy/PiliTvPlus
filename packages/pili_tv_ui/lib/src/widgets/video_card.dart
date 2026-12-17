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
///
/// The card has **no opaque body**: the cover sits on its own rounded corners
/// and the title/subtitle float on the page background. Playback counters and
/// duration share one bottom-aligned scrim on the cover, so the metadata stays
/// with the artwork instead of adding a second text row below it. The old solid
/// `surface` fill made every tile read as a heavy dark slab; letting the
/// artwork and the page colour carry the card keeps the grid light.
class TvVideoCard extends StatelessWidget {
  const TvVideoCard({required this.data, this.onTap, super.key});

  final TvVideoCardData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      // Transparent body: the cover + floating metadata replace the old solid
      // slab. Material is still required so InkWell has an ancestor.
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // The cover absorbs whatever height the tile has left, so the
            // card always fills its grid cell edge to edge. It carries its own
            // rounded clip now that the card body is transparent — this keeps
            // all four corners soft instead of only the top two.
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    TvNetworkImage(data.coverUrl),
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
                    if (data.viewCount > 0 ||
                        data.danmakuCount > 0 ||
                        data.durationSeconds > 0)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        // Bottom edge matches the cover exactly; the gradient
                        // replaces the old standalone scrim and duration pill.
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(
                            TvSpacing.sm,
                            TvSpacing.xl,
                            TvSpacing.sm,
                            TvSpacing.sm,
                          ),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: <Color>[
                                Colors.transparent,
                                Color(0xB3000000),
                              ],
                              stops: <double>[0, 1],
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              if (data.viewCount > 0)
                                Flexible(
                                  child: _CoverMetric(
                                    icon: Icons.play_arrow_outlined,
                                    label: _formatCount(data.viewCount),
                                  ),
                                ),
                              if (data.viewCount > 0 && data.danmakuCount > 0)
                                const SizedBox(width: TvSpacing.sm),
                              if (data.danmakuCount > 0)
                                Flexible(
                                  child: _CoverMetric(
                                    icon: Icons.subtitles_outlined,
                                    label: _formatCount(data.danmakuCount),
                                  ),
                                ),
                              if ((data.viewCount > 0 ||
                                      data.danmakuCount > 0) &&
                                  data.durationSeconds > 0)
                                const SizedBox(width: TvSpacing.sm),
                              if (data.durationSeconds > 0)
                                _CoverMetric(
                                  icon: Icons.schedule_outlined,
                                  label: _formatDuration(data.durationSeconds),
                                ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            // Fixed-height text block keeps covers aligned across a row.
            // The enclosing TvFocusable scales cover + text together (up to
            // 1.12 at the bounce peak), so keep this padding tight: large
            // vertical insets would turn into a visible empty band under the
            // artwork once the card is enlarged, and push the focus rim away
            // from the text.
            Padding(
              padding: const EdgeInsets.all(TvSpacing.xs),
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

/// One icon + value pair on the cover scrim.
class _CoverMetric extends StatelessWidget {
  const _CoverMetric({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      Icon(icon, size: 14, color: Colors.white),
      const SizedBox(width: 3),
      Flexible(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}

/// Short counter text: `1.2万` / `1.2k` past the locale's compact threshold.
String _formatCount(int count) {
  final bool zh = LocaleSettings.currentLocale == AppLocale.zhCn;
  final int threshold = zh ? 10000 : 1000;
  if (count < threshold) return '$count';
  final double scaled = count / threshold;
  final String value = scaled
      .toStringAsFixed(1)
      .replaceAll(RegExp(r'\.0$'), '');
  return '$value${zh ? '万' : 'k'}';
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
