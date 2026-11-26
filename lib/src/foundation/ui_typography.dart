import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Type scale of the Google UI design system (Material 3).
///
/// Uses **Google Sans** (via `google_fonts`) in regular (400), medium (500)
/// and semibold (600), with **Google Sans Code** for monospace values.
///
/// | Style | Use | Size / line | Weight |
/// |---|---|---|---|
/// | displayLarge | hero numbers | 48 / 56 | 500 |
/// | displayMedium | big totals | 40 / 48 | 500 |
/// | displaySmall | screen title | 32 / 40 | 500 |
/// | headlineLarge | H1 | 28 / 36 | 500 |
/// | headlineMedium | H2 | 24 / 32 | 500 |
/// | headlineSmall | H3, dialog title | 22 / 28 | 500 |
/// | titleLarge | app bar, card title | 20 / 26 | 500 |
/// | titleMedium | section title, list title | 16 / 24 | 500 |
/// | titleSmall | small title | 14 / 20 | 500 |
/// | bodyLarge | lead text | 16 / 24 | 400 |
/// | bodyMedium | body | 14 / 20 | 400 |
/// | bodySmall | caption (muted) | 12 / 16 | 400 |
/// | labelLarge | buttons, chips | 14 / 20 | 500 |
/// | labelMedium | small buttons, tags | 12 / 16 | 500 |
/// | labelSmall | badges | 11 / 16 | 500 |
///
/// Pass a `fontFamily` to `UiTheme.light` / `UiTheme.dark` to use a bundled
/// font instead, or set [UiTypography.useGoogleFonts] to `false` (tests,
/// offline builds) to fall back to the platform font.
abstract final class UiTypography {
  /// When false, no font is fetched from Google Fonts.
  static bool useGoogleFonts = true;

  /// Builds the [TextTheme] for one palette.
  static TextTheme textTheme({required Color text, required Color muted, String? fontFamily}) {
    TextStyle s(double size, double line, FontWeight w, {Color? color, double tracking = 0}) => TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: w,
      height: line / size,
      letterSpacing: tracking,
      color: color ?? text,
    );
    const medium = FontWeight.w500;
    const regular = FontWeight.w400;

    final base = TextTheme(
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
    if (fontFamily != null || !useGoogleFonts) return base;
    return GoogleFonts.googleSansTextTheme(base);
  }

  /// Monospaced style for codes, OTPs, IDs and tabular numbers.
  static TextStyle mono({double fontSize = 14, FontWeight fontWeight = FontWeight.w500, Color? color}) {
    final style = TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      fontFamily: 'monospace',
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return useGoogleFonts ? GoogleFonts.googleSansCode(textStyle: style) : style;
  }
}
