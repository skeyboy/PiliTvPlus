library;

import 'dart:ui' show ImageFilter;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pili_tv_platform/pili_tv_platform.dart';

/// Full-bleed, heavily dimmed and blurred cover used as a page backdrop.
///
/// Intended for home and section pages that want the currently focused
/// cover to tint the whole screen. The widget is wrapped in
/// [IgnorePointer] so it never steals focus or taps, and the blurred layer
/// sits inside a [RepaintBoundary] so the filter is not recomputed every
/// frame.
///
/// This is the most expensive single layer in the app: [ImageFiltered] runs a
/// saveLayer over the whole screen and the backdrop changes once per focused
/// card, i.e. once per D-pad press. So it decodes small (the blur hides the
/// detail) and takes its sigma from the device profile rather than a constant.
///
/// The widget itself never animates. [TvBackdropLayer] cross-fades two of
/// these cached layers; the [RepaintBoundary] below keeps that fade on the
/// compositor instead of re-running the blur every frame.
class TvFocusBackdrop extends StatelessWidget {
  const TvFocusBackdrop({
    required this.coverUrl,
    this.opacity = 1.0,
    this.blurSigma,
    this.includeDimming = true,
    super.key,
  });

  final String coverUrl;

  /// Opacity of the blurred cover, from 0 (invisible) to 1 (fully visible).
  final double opacity;

  /// Blur strength in logical pixels; defaults to the device profile budget.
  final double? blurSigma;

  /// Whether to paint the readability gradient.
  ///
  /// A cross-fading layer sets this to false and paints [TvBackdropDimming]
  /// once outside the switcher; otherwise two overlapping gradients would
  /// briefly darken the screen during the transition.
  final bool includeDimming;

  /// Source decode width. An 18 px blur destroys the detail anyway.
  static const int _decodeWidth = 640;

  @override
  Widget build(BuildContext context) {
    final double sigma = blurSigma ?? TvPlatform.profile.backdropBlurSigma;
    return IgnorePointer(
      child: RepaintBoundary(
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            Opacity(
              opacity: opacity,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                  sigmaX: sigma,
                  sigmaY: sigma,
                  tileMode: TileMode.decal,
                ),
                child: CachedNetworkImage(
                  imageUrl: coverUrl,
                  fit: BoxFit.cover,
                  memCacheWidth: _decodeWidth,
                  // Already blurred: the expensive sampling pass is invisible.
                  filterQuality: FilterQuality.low,
                  fadeInDuration: Duration.zero,
                  placeholder: (BuildContext context, String url) =>
                      const SizedBox.shrink(),
                  errorWidget:
                      (BuildContext context, String url, Object error) =>
                          const SizedBox.shrink(),
                ),
              ),
            ),
            if (includeDimming) const TvBackdropDimming(),
          ],
        ),
      ),
    );
  }
}

/// Dimming gradient that keeps page text readable over the cover.
///
/// Kept separate from the blurred image so a cross-fade can paint it once,
/// outside the switching layers.
class TvBackdropDimming extends StatelessWidget {
  const TvBackdropDimming({super.key});

  @override
  Widget build(BuildContext context) => const DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[
          // Light enough that the cover is unmistakably the page background,
          // heavy enough that card text keeps contrast.
          Color(0x80_0B0D14),
          Color(0xCC_0B0D14),
        ],
        stops: <double>[0.0, 1.0],
      ),
    ),
  );
}
