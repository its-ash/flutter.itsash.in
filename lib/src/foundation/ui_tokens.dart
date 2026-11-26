import 'package:flutter/material.dart';

/// Spacing scale (4 pt grid). Use these for padding, gaps and margins.
abstract final class UiSpace {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  /// Default horizontal page padding (Material 3 compact grid: 16 dp).
  static const double page = 16;
}

/// Corner radius scale (Google UI / Material 3, see `DESIGN.md`).
abstract final class UiRadius {
  /// Checkboxes, small tags.
  static const double xs = 4;

  /// Chips, tooltips, menu rows, tags.
  static const double sm = 8;

  /// Fields, option tiles, image thumbnails, menus.
  static const double md = 12;

  /// Cards, FABs, promo cards, banners, list groups.
  static const double lg = 16;

  /// Sheets, dialogs, full-bleed panels (Material 3 28 dp).
  static const double xl = 28;

  /// Pills: buttons, nav indicators, segmented controls, steppers, avatars.
  static const double full = 999;

  static BorderRadius all(double r) => BorderRadius.all(Radius.circular(r));
  static BorderRadius top(double r) => BorderRadius.vertical(top: Radius.circular(r));
}

/// Durations and curves for motion. Respect `MediaQuery.disableAnimations`
/// with [UiMotion.of].
abstract final class UiMotion {
  static const Duration fast = Duration(milliseconds: 120);
  static const Duration normal = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 360);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutQuart;
  static const Curve bounce = Curves.easeOutBack;

  /// Returns [d], or zero when the user asked for reduced motion.
  static Duration of(BuildContext context, Duration d) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false ? Duration.zero : d;
}

/// Google Material elevation shadows (key + ambient layers using Google's
/// neutral #3C4043 shadow tint in light mode).
abstract final class UiShadows {
  static Color _s1(Brightness b) => b == Brightness.dark ? const Color(0x66000000) : const Color(0x263C4043);
  static Color _s2(Brightness b) => b == Brightness.dark ? const Color(0x3D000000) : const Color(0x143C4043);

  /// Level 1: slider thumbs, raised chips, small floating controls.
  static List<BoxShadow> sm(Brightness b) => [
    BoxShadow(color: _s1(b), blurRadius: 2, offset: const Offset(0, 1)),
    BoxShadow(color: _s2(b), blurRadius: 3, spreadRadius: 1, offset: const Offset(0, 1)),
  ];

  /// Level 2: FABs, menus, popovers, toasts, elevated cards.
  static List<BoxShadow> md(Brightness b) => [
    BoxShadow(color: _s1(b), blurRadius: 4, offset: const Offset(0, 2)),
    BoxShadow(color: _s2(b), blurRadius: 8, spreadRadius: 2, offset: const Offset(0, 4)),
  ];

  /// Level 3: dialogs and modal sheets.
  static List<BoxShadow> lg(Brightness b) => [
    BoxShadow(color: _s1(b), blurRadius: 8, offset: const Offset(0, 4)),
    BoxShadow(color: _s2(b), blurRadius: 18, spreadRadius: 4, offset: const Offset(0, 8)),
  ];

  /// Focus ring drawn around keyboard-focused controls.
  static List<BoxShadow> ring(Color color) => [
    BoxShadow(color: color.withValues(alpha: color.a * 0.35), spreadRadius: 3),
  ];
}

/// Window size classes (Material 3 widths).
enum UiBreakpoint {
  /// Phones in portrait, under 600 dp.
  compact,

  /// Large phones in landscape, small tablets: 600–839 dp.
  medium,

  /// Tablets, small laptops: 840–1199 dp.
  expanded,

  /// Desktop: 1200 dp and wider.
  large;

  static UiBreakpoint of(double width) => width < 600
      ? compact
      : width < 840
      ? medium
      : width < 1200
      ? expanded
      : large;

  bool operator >=(UiBreakpoint other) => index >= other.index;
  bool operator <(UiBreakpoint other) => index < other.index;
}
