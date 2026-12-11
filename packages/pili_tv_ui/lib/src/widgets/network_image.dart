library;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pili_tv_core/pili_tv_core.dart';

/// Network image with a deterministic gradient fallback for TV screens.
///
/// Uses [CachedNetworkImage] for disk/memory caching and a bounded in-memory
/// decode width, while the placeholder keeps layout stable while loading or
/// on failure.
class TvNetworkImage extends StatelessWidget {
  const TvNetworkImage(this.url, {this.fit = BoxFit.cover, super.key});

  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (url.trim().isEmpty) {
      return const _TvImagePlaceholder();
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      memCacheWidth: 960,
      filterQuality: FilterQuality.medium,
      useOldImageOnUrlChange: true,
      placeholder: (_, __) => const _TvImagePlaceholder(),
      errorWidget: (_, __, ___) => const _TvImagePlaceholder(),
    );
  }
}

class _TvImagePlaceholder extends StatelessWidget {
  const _TvImagePlaceholder();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [TvPalette.surfaceRaised, TvPalette.surface],
      ),
    ),
    child: Center(
      child: Icon(
        Icons.image_outlined,
        size: 44,
        color: TvPalette.onBackgroundMuted.withValues(alpha: 0.55),
      ),
    ),
  );
}
