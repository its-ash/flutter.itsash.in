import 'package:flutter/material.dart';

/// Type scale of the Google UI design system (Material 3).
///
/// Uses bundled **Google Sans** (`package: 'theme'`) in regular (400), medium
/// (500), semibold (600) and bold (700), with bundled **Google Sans Code** for
/// monospace values — 100% offline with zero network calls or startup flash.
abstract final class UiTypography {
  /// When false (used by widget tests), uses the platform/test default font.
  static bool useGoogleFonts = true;

  static const String _sansFamily = 'GoogleSans';
  static const String _monoFamily = 'GoogleSansCode';
  static const String _pkg = 'theme';

  /// Builds the [TextTheme] for one palette.
  static TextTheme textTheme({required Color text, required Color muted, String? fontFamily}) {
    final useBundled = fontFamily == null && useGoogleFonts;
    final family = fontFamily ?? (useBundled ? _sansFamily : null);
    final pkg = useBundled ? _pkg : null;

    TextStyle s(double size, double line, FontWeight w, {Color? color, double tracking = 0}) => TextStyle(
      fontFamily: family,
      package: pkg,
      fontSize: size,
      fontWeight: w,
      height: line / size,
      letterSpacing: tracking,
      color: color ?? text,
    );
    const medium = FontWeight.w500;
    const regular = FontWeight.w400;

    return TextTheme(
      displayLarge: s(48, 56, medium, tracking: -0.25),
      displayMedium: s(40, 48, medium),
      displaySmall: s(32, 40, medium),
      headlineLarge: s(28, 36, medium),
      headlineMedium: s(24, 32, medium),
      headlineSmall: s(22, 28, medium),
      titleLarge: s(20, 26, medium),
      titleMedium: s(16, 24, medium, tracking: 0.1),
      titleSmall: s(14, 20, medium, tracking: 0.1),
      bodyLarge: s(16, 24, regular, tracking: 0.15),
      bodyMedium: s(14, 20, regular, tracking: 0.15),
      bodySmall: s(12, 16, regular, color: muted, tracking: 0.2),
      labelLarge: s(14, 20, medium, tracking: 0.1),
      labelMedium: s(12, 16, medium, tracking: 0.2),
      labelSmall: s(11, 16, medium, tracking: 0.3),
    );
  }

  /// Monospaced style for codes, OTPs, IDs and tabular numbers.
  static TextStyle mono({double fontSize = 14, FontWeight fontWeight = FontWeight.w500, Color? color}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      fontFamily: useGoogleFonts ? _monoFamily : 'monospace',
      package: useGoogleFonts ? _pkg : null,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}
