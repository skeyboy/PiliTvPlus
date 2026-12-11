library;

import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_platform/pili_tv_platform.dart';

/// Network image with a deterministic gradient fallback for TV screens.
///
/// Uses [CachedNetworkImage] for disk/memory caching. The decoded size is
/// derived from the box the image is painted into (logical size × device pixel
/// ratio, rounded up to a 64 px bucket) instead of a fixed width: a 4-up grid
/// on a 1080p TV shows a cover ~230 logical pixels wide, and decoding the
/// CDN's 1280 px source for it costs roughly sixteen times the memory for no
/// visible gain. Oversized decodes are the main way a grid of covers pushes a
/// 1 GB box into its image-cache ceiling, then into GC pauses.
class TvNetworkImage extends StatelessWidget {
  const TvNetworkImage(
    this.url, {
    this.fit = BoxFit.cover,
    this.decodeWidth,
    this.fadeIn = true,
    super.key,
  });

  final String url;
  final BoxFit fit;

  /// Explicit decode width in device pixels; skips the layout-derived sizing.
  final int? decodeWidth;

  /// Whether to cross-fade once decoded. Covers fade briefly; the full-screen
  /// backdrop does not, because it re-blurs the whole screen on every change.
  final bool fadeIn;

  /// Decode widths are bucketed to this many pixels so two tiles that measure
  /// 231 px and 232 px share a single cache entry instead of decoding twice.
  static const int _bucket = 64;

  @override
  Widget build(BuildContext context) {
    if (url.trim().isEmpty) {
      return const _TvImagePlaceholder();
    }
    final Duration fade = fadeIn
        ? const Duration(milliseconds: 150)
        : Duration.zero;
    if (decodeWidth != null) {
      return _image(decodeWidth!, fade);
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) =>
          _image(_decodeWidthFor(context, constraints), fade),
    );
  }

  Widget _image(int width, Duration fade) => CachedNetworkImage(
    imageUrl: url,
    fit: fit,
    memCacheWidth: width,
    filterQuality: FilterQuality.medium,
    fadeInDuration: fade,
    useOldImageOnUrlChange: true,
    placeholder: (_, __) => const _TvImagePlaceholder(),
    errorWidget: (_, __, ___) => const _TvImagePlaceholder(),
  );

  /// Decode width for the current layout box, capped by the device profile.
  static int _decodeWidthFor(BuildContext context, BoxConstraints box) {
    final int cap = TvPlatform.profile.maxDecodeWidth;
    if (!box.hasBoundedWidth || box.maxWidth <= 0) {
      // Unbounded (scroll view without a viewport clamp): use the historical
      // default, still bounded by the device ceiling.
      return math.min(960, cap);
    }
    // Covers are 16:9: a tile that is limited by its *height* still needs the
    // width that fills that height, otherwise BoxFit.cover upscales a blurry
    // decode.
    final double target = box.hasBoundedHeight && box.maxHeight > 0
        ? math.max(box.maxWidth, box.maxHeight * 16 / 9)
        : box.maxWidth;
    final double dpr = MediaQuery.devicePixelRatioOf(context);
    final int pixels = (target * dpr).ceil();
    return _bucketize(pixels, cap);
  }

  static int _bucketize(int pixels, int cap) {
    final int clamped = pixels.clamp(_bucket, cap);
    final int rounded = ((clamped + _bucket - 1) ~/ _bucket) * _bucket;
    return math.min(rounded, cap);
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
