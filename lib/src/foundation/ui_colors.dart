import 'package:flutter/material.dart';

import 'package:theme/src/foundation/ui_status.dart';

/// Semantic color palette of the design system.
///
/// There are exactly two palettes: [UiColors.light] and [UiColors.dark].
/// An app may pass its own `accent`; every other color is fixed so all apps
/// share one look.
///
/// Read it with `context.colors` (see `UiContext`).
@immutable
class UiColors extends ThemeExtension<UiColors> {
  const UiColors({
    required this.brightness,
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.surfaceRaised,
    required this.surfaceInverse,
    required this.onSurfaceInverse,
    required this.border,
    required this.borderStrong,
    required this.text,
    required this.textMuted,
    required this.textSubtle,
    required this.textDisabled,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
    required this.onAccentSoft,
    required this.success,
    required this.onSuccess,
    required this.successSoft,
    required this.onSuccessSoft,
    required this.warning,
    required this.onWarning,
    required this.warningSoft,
    required this.onWarningSoft,
    required this.danger,
    required this.onDanger,
    required this.dangerSoft,
    required this.onDangerSoft,
    required this.info,
    required this.onInfo,
    required this.infoSoft,
    required this.onInfoSoft,
    required this.scrim,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.chart,
  });

  /// Default accent (Google Blue). See `DESIGN.md`.
  static const Color defaultAccentLight = Color(0xFF1A73E8);

  /// Dark-mode default accent (Google Material 3 dark primary blue).
  static const Color defaultAccentDark = Color(0xFFA8C7FA);

  /// Light neutral state overlay: Google ink at 8%, blending to ~#F0F1F2 on white.
  static const Color overlay = Color(0x141F1F1F);

  /// Dark neutral state overlay: light neutral ink at 10%.
  static const Color overlayDark = Color(0x1AE3E3E3);

  /// Google neutral surface & ink scale, steps 1..9 (light mode). 1 is the
  /// background, 9 the foreground.
  static const List<Color> grayLight = [
    Color(0xFFFFFFFF), Color(0xFFF0F4F9), Color(0xFFE1E6EE), Color(0xFFC4C7C5), Color(0xFF8E918F), //
    Color(0xFF5F6368), Color(0xFF444746), Color(0xFF303134), Color(0xFF1F1F1F),
  ];

  /// Google Material 3 dark surface & ink scale, steps 1..9.
  static const List<Color> grayDark = [
    Color(0xFF131314), Color(0xFF1E1F20), Color(0xFF282A2C), Color(0xFF444746), Color(0xFF5F6368), //
    Color(0xFF9AA0A6), Color(0xFFC4C7C5), Color(0xFFE3E3E3), Color(0xFFF1F3F4),
  ];

  /// The light palette. Pass [accent] to use a custom brand color.
  factory UiColors.light({Color? accent}) {
    const g = grayLight;
    final a = accent ?? defaultAccentLight;
    return UiColors(
      brightness: Brightness.light,
      background: g[0],
      surface: g[1],
      surfaceMuted: overlay,
      surfaceRaised: g[0],
      surfaceInverse: const Color(0xFF303134),
      onSurfaceInverse: g[0],
      border: const Color(0xFFDADCE0),
      borderStrong: const Color(0xFF8E918F),
      text: g[8],
      textMuted: g[6],
      textSubtle: g[5],
      textDisabled: g[4],
      accent: a,
      onAccent: _on(a),
      accentSoft: a.withValues(alpha: 0.14),
      onAccentSoft: _shade(a, maxLightness: 0.36),
      success: const Color(0xFF1E8E3E),
      onSuccess: Colors.white,
      successSoft: const Color(0x1F1E8E3E),
      onSuccessSoft: const Color(0xFF137333),
      warning: const Color(0xFFF9AB00),
      onWarning: g[8],
      warningSoft: const Color(0x29F9AB00),
      onWarningSoft: const Color(0xFFB06000),
      danger: const Color(0xFFD93025),
      onDanger: Colors.white,
      dangerSoft: const Color(0x1AD93025),
      onDangerSoft: const Color(0xFFB3261E),
      info: const Color(0xFF1A73E8),
      onInfo: Colors.white,
      infoSoft: const Color(0x1A1A73E8),
      onInfoSoft: const Color(0xFF174EA6),
      scrim: const Color(0x661F1F1F),
      shimmerBase: g[1],
      shimmerHighlight: g[0],
      chart: [
        a,
        const Color(0xFF1E8E3E),
        const Color(0xFFF9AB00),
        const Color(0xFFD93025),
        const Color(0xFF12B5CB),
        const Color(0xFF9334E6),
        const Color(0xFFE52592),
        const Color(0xFF5F6368),
      ],
    );
  }

  /// The dark palette. Pass [accent] to use a custom brand color; it is
  /// lightened when needed so it stays readable on dark surfaces.
  factory UiColors.dark({Color? accent}) {
    const g = grayDark;
    final a = accent == null ? defaultAccentDark : _tint(accent, minLightness: 0.65);
    return UiColors(
      brightness: Brightness.dark,
      background: g[0],
      surface: g[1],
      surfaceMuted: overlayDark,
      surfaceRaised: const Color(0xFF282A2C),
      surfaceInverse: g[7],
      onSurfaceInverse: const Color(0xFF1F1F1F),
      border: const Color(0xFF333537),
      borderStrong: const Color(0xFF8E918F),
      text: g[8],
      textMuted: g[6],
      textSubtle: g[5],
      textDisabled: g[4],
      accent: a,
      onAccent: _on(a),
      accentSoft: a.withValues(alpha: 0.22),
      onAccentSoft: _tint(a, minLightness: 0.84),
      success: const Color(0xFF81C995),
      onSuccess: g[0],
      successSoft: const Color(0x3381C995),
      onSuccessSoft: const Color(0xFFA8DAB5),
      warning: const Color(0xFFFDD663),
      onWarning: g[0],
      warningSoft: const Color(0x33FDD663),
      onWarningSoft: const Color(0xFFFDE293),
      danger: const Color(0xFFF28B82),
      onDanger: g[0],
      dangerSoft: const Color(0x33F28B82),
      onDangerSoft: const Color(0xFFF6AEA9),
      info: const Color(0xFF8AB4F8),
      onInfo: g[0],
      infoSoft: const Color(0x338AB4F8),
      onInfoSoft: const Color(0xFFAECBFA),
      scrim: const Color(0x99000000),
      shimmerBase: g[1],
      shimmerHighlight: g[2],
      chart: [
        a,
        const Color(0xFF81C995),
        const Color(0xFFFDD663),
        const Color(0xFFF28B82),
        const Color(0xFF78D9EC),
        const Color(0xFFC58AF9),
        const Color(0xFFFF8BCB),
        const Color(0xFF9AA0A6),
      ],
    );
  }

  final Brightness brightness;

  /// App canvas behind everything (scaffold background).
  final Color background;

  /// Cards, sheets, app bars, list groups.
  final Color surface;

  /// Subtle fills: inputs, hovered rows, tracks, "dim" buttons and controls.
  /// Translucent (the design's Overlay), so it works on any surface. Use
  /// `Color.alphaBlend(surfaceMuted, surface)` where an opaque color is needed.
  final Color surfaceMuted;

  /// Floating layers: menus, popovers, dialogs.
  final Color surfaceRaised;

  /// Tooltips and snackbars.
  final Color surfaceInverse;
  final Color onSurfaceInverse;

  /// Hairline borders and dividers (translucent Overlay).
  final Color border;

  /// Borders of interactive controls (checkbox, outline button).
  final Color borderStrong;

  /// Primary text and icons.
  final Color text;

  /// Secondary text: subtitles, descriptions.
  final Color textMuted;

  /// Tertiary text: hints, captions, placeholders.
  final Color textSubtle;

  /// Text and icons of disabled controls.
  final Color textDisabled;

  final Color accent;
  final Color onAccent;

  /// Tinted accent background (selected rows, soft buttons, active nav pill).
  final Color accentSoft;

  /// Text and icons on [accentSoft].
  final Color onAccentSoft;

  final Color success;
  final Color onSuccess;
  final Color successSoft;
  final Color onSuccessSoft;
  final Color warning;
  final Color onWarning;
  final Color warningSoft;
  final Color onWarningSoft;
  final Color danger;
  final Color onDanger;
  final Color dangerSoft;
  final Color onDangerSoft;
  final Color info;
  final Color onInfo;
  final Color infoSoft;
  final Color onInfoSoft;

  /// Modal barrier color.
  final Color scrim;
  final Color shimmerBase;
  final Color shimmerHighlight;

  /// Eight distinct series colors for charts. Index with `chart[i % chart.length]`.
  final List<Color> chart;

  bool get isDark => brightness == Brightness.dark;

  /// Step [step] (1..9) of the design's gray scale for this mode: 1 is the
  /// background, 9 the foreground. Use it for the few spots the semantic
  /// colors do not cover (tracks, keys, rest bars).
  Color gray(int step) => (isDark ? grayDark : grayLight)[(step - 1).clamp(0, 8)];

  /// Opaque version of [surfaceMuted] on [surface].
  Color get surfaceMutedSolid => Color.alphaBlend(surfaceMuted, surface);

  /// The four colors of a [UiStatus].
  UiTone tone(UiStatus status) => switch (status) {
    UiStatus.neutral => UiTone(color: text, onColor: background, soft: surfaceMuted, onSoft: text),
    UiStatus.accent => UiTone(color: accent, onColor: onAccent, soft: accentSoft, onSoft: onAccentSoft),
    UiStatus.info => UiTone(color: info, onColor: onInfo, soft: infoSoft, onSoft: onInfoSoft),
    UiStatus.success => UiTone(color: success, onColor: onSuccess, soft: successSoft, onSoft: onSuccessSoft),
    UiStatus.warning => UiTone(color: warning, onColor: onWarning, soft: warningSoft, onSoft: onWarningSoft),
    UiStatus.danger => UiTone(color: danger, onColor: onDanger, soft: dangerSoft, onSoft: onDangerSoft),
  };

  /// Series color for chart index [i]; wraps around.
  Color chartColor(int i) => chart[i % chart.length];

  static UiColors of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<UiColors>() ?? (theme.brightness == Brightness.dark ? UiColors.dark() : UiColors.light());
  }

  @override
  UiColors copyWith({Color? accent}) {
    if (accent == null) return this;
    return isDark ? UiColors.dark(accent: accent) : UiColors.light(accent: accent);
  }

  @override
  UiColors lerp(covariant UiColors? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return UiColors(
      brightness: t < 0.5 ? brightness : other.brightness,
      background: c(background, other.background),
      surface: c(surface, other.surface),
      surfaceMuted: c(surfaceMuted, other.surfaceMuted),
      surfaceRaised: c(surfaceRaised, other.surfaceRaised),
      surfaceInverse: c(surfaceInverse, other.surfaceInverse),
      onSurfaceInverse: c(onSurfaceInverse, other.onSurfaceInverse),
      border: c(border, other.border),
      borderStrong: c(borderStrong, other.borderStrong),
      text: c(text, other.text),
      textMuted: c(textMuted, other.textMuted),
      textSubtle: c(textSubtle, other.textSubtle),
      textDisabled: c(textDisabled, other.textDisabled),
      accent: c(accent, other.accent),
      onAccent: c(onAccent, other.onAccent),
      accentSoft: c(accentSoft, other.accentSoft),
      onAccentSoft: c(onAccentSoft, other.onAccentSoft),
      success: c(success, other.success),
      onSuccess: c(onSuccess, other.onSuccess),
      successSoft: c(successSoft, other.successSoft),
      onSuccessSoft: c(onSuccessSoft, other.onSuccessSoft),
      warning: c(warning, other.warning),
      onWarning: c(onWarning, other.onWarning),
      warningSoft: c(warningSoft, other.warningSoft),
      onWarningSoft: c(onWarningSoft, other.onWarningSoft),
      danger: c(danger, other.danger),
      onDanger: c(onDanger, other.onDanger),
      dangerSoft: c(dangerSoft, other.dangerSoft),
      onDangerSoft: c(onDangerSoft, other.onDangerSoft),
      info: c(info, other.info),
      onInfo: c(onInfo, other.onInfo),
      infoSoft: c(infoSoft, other.infoSoft),
      onInfoSoft: c(onInfoSoft, other.onInfoSoft),
      scrim: c(scrim, other.scrim),
      shimmerBase: c(shimmerBase, other.shimmerBase),
      shimmerHighlight: c(shimmerHighlight, other.shimmerHighlight),
      chart: [for (var i = 0; i < chart.length; i++) c(chart[i], other.chart[i % other.chart.length])],
    );
  }

  // White on mid-tone accents (Google Blue, green, red); dark ink on light
  // accents (dark-mode sky blue, yellow, mint).
  static Color _on(Color c) => c.computeLuminance() > 0.45 ? const Color(0xFF1F1F1F) : Colors.white;

  static Color _shade(Color c, {required double maxLightness}) {
    final hsl = HSLColor.fromColor(c);
    return hsl.lightness <= maxLightness ? c : hsl.withLightness(maxLightness).toColor();
  }

  static Color _tint(Color c, {required double minLightness}) {
    final hsl = HSLColor.fromColor(c);
    return hsl.lightness >= minLightness ? c : hsl.withLightness(minLightness).toColor();
  }
}

/// The four colors that make up one [UiStatus]: a solid [color] with
/// [onColor] content, and a tinted [soft] background with [onSoft] content.
@immutable
class UiTone {
  const UiTone({required this.color, required this.onColor, required this.soft, required this.onSoft});

  final Color color;
  final Color onColor;
  final Color soft;
  final Color onSoft;
}
