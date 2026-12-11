import 'package:flutter/material.dart';

/// Design tokens and base theme shared by TV packages.
abstract final class TvPalette {
  static const Color background = Color(0xFF0B0D14);
  static const Color surface = Color(0xFF151927);
  static const Color surfaceRaised = Color(0xFF202637);
  static const Color primary = Color(0xFFFF6699);
  static const Color secondary = Color(0xFF62D6FF);
  static const Color onBackground = Color(0xFFF5F6FA);
  static const Color onBackgroundMuted = Color(0xFF9AA3B8);
  static const Color outline = Color(0xFF343B4F);
  static const Color error = Color(0xFFFF7A7A);
}

abstract final class TvSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

abstract final class AppTheme {
  static ThemeData tv() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(
        primary: TvPalette.primary,
        secondary: TvPalette.secondary,
        surface: TvPalette.surface,
        onSurface: TvPalette.onBackground,
        error: TvPalette.error,
      ),
      scaffoldBackgroundColor: TvPalette.background,
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: TvPalette.onBackground,
        displayColor: TvPalette.onBackground,
      ),
      splashFactory: NoSplash.splashFactory,
    );
  }
}
