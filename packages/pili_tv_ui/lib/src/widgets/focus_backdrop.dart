library;

import 'dart:ui' show ImageFilter;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Full-bleed, heavily dimmed and blurred cover used as a page backdrop.
///
/// Intended for home and section pages that want the currently focused
/// cover to tint the whole screen. The widget is wrapped in
/// [IgnorePointer] so it never steals focus or taps, and the blurred layer
/// sits inside a [RepaintBoundary] so the filter is not recomputed every
/// frame.
class TvFocusBackdrop extends StatelessWidget {
  const TvFocusBackdrop({
    required this.coverUrl,
    this.opacity = 1.0,
    this.blurSigma = 18,
    super.key,
  });

  final String coverUrl;

  /// Opacity of the blurred cover, from 0 (invisible) to 1 (fully visible).
  final double opacity;

  /// Blur strength in logical pixels.
  final double blurSigma;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            Opacity(
              opacity: opacity,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                  sigmaX: blurSigma,
                  sigmaY: blurSigma,
                  tileMode: TileMode.decal,
                ),
                child: CachedNetworkImage(
                  imageUrl: coverUrl,
                  fit: BoxFit.cover,
                  memCacheWidth: 640,
                  fadeInDuration: const Duration(milliseconds: 200),
                  placeholder: (BuildContext context, String url) =>
                      const SizedBox.shrink(),
                  errorWidget:
                      (BuildContext context, String url, Object error) =>
                          const SizedBox.shrink(),
                ),
              ),
            ),
            // Dimming gradient keeps the text layer readable while still
            // letting the cover show through faintly.
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    // Light enough that the cover is unmistakably the page
                    // background, heavy enough that card text keeps contrast.
                    Color(0x80_0B0D14),
                    Color(0xCC_0B0D14),
                  ],
                  stops: <double>[0.0, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
