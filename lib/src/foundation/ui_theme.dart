import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:theme/src/foundation/ui_colors.dart';
import 'package:theme/src/foundation/ui_tokens.dart';
import 'package:theme/src/foundation/ui_typography.dart';

/// Builds the two [ThemeData]s of the design system.
///
/// ```dart
/// MaterialApp(theme: UiTheme.light(), darkTheme: UiTheme.dark());
/// ```
/// Or use `UiApp`, which does this for you.
abstract final class UiTheme {
  static ThemeData light({Color? accent, String? fontFamily}) =>
      fromColors(UiColors.light(accent: accent), fontFamily: fontFamily);

  static ThemeData dark({Color? accent, String? fontFamily}) =>
      fromColors(UiColors.dark(accent: accent), fontFamily: fontFamily);

  /// Builds a full Material 3 theme from a palette. Every built-in Material
  /// widget is styled, so plain `ElevatedButton`, `TextField`, `Switch` etc.
  /// match the `Ui*` components.
  static ThemeData fromColors(UiColors c, {String? fontFamily}) {
    final dark = c.isDark;
    final text = UiTypography.textTheme(text: c.text, muted: c.textMuted, fontFamily: fontFamily);
    final label = text.labelLarge!;

    final scheme = ColorScheme(
      brightness: c.brightness,
      primary: c.accent,
      onPrimary: c.onAccent,
      primaryContainer: c.accentSoft,
      onPrimaryContainer: c.onAccentSoft,
      secondary: c.text,
      onSecondary: c.background,
      secondaryContainer: c.surfaceMuted,
      onSecondaryContainer: c.text,
      tertiary: c.info,
      onTertiary: c.onInfo,
      tertiaryContainer: c.infoSoft,
      onTertiaryContainer: c.onInfoSoft,
      error: c.danger,
      onError: c.onDanger,
      errorContainer: c.dangerSoft,
      onErrorContainer: c.onDangerSoft,
      surface: c.background,
      onSurface: c.text,
      onSurfaceVariant: c.textMuted,
      surfaceDim: c.gray(3),
      surfaceBright: c.surfaceRaised,
      surfaceContainerLowest: c.background,
      surfaceContainerLow: c.surface,
      surfaceContainer: c.surface,
      surfaceContainerHigh: c.gray(3),
      surfaceContainerHighest: c.gray(3),
      outline: c.borderStrong,
      outlineVariant: c.border,
      inverseSurface: c.surfaceInverse,
      onInverseSurface: c.onSurfaceInverse,
      inversePrimary: dark ? UiColors.defaultAccentLight : UiColors.defaultAccentDark,
      shadow: Colors.black,
      scrim: Colors.black,
      surfaceTint: Colors.transparent,
    );

    final r = UiRadius.all;
    final regular = label.copyWith(fontWeight: FontWeight.w400);
    // Buttons: 48 high pills, 28/12 padding (Nova, see DESIGN.md).
    final pill = RoundedRectangleBorder(borderRadius: r(UiRadius.full));
    final controlShape = pill;
    const controlSize = Size(64, 48);
    const controlPadding = EdgeInsets.symmetric(horizontal: 28, vertical: 12);
    final disabledFill = c.gray(3);

    OutlineInputBorder inputBorder(Color color, [double width = 1]) => OutlineInputBorder(
      borderRadius: r(UiRadius.md),
      borderSide: BorderSide(color: color, width: width),
    );

    final overlay = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
      statusBarBrightness: c.brightness,
      systemNavigationBarColor: c.surface,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: dark ? Brightness.light : Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: c.brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      textTheme: text,
      primaryTextTheme: text,
      scaffoldBackgroundColor: c.background,
      canvasColor: c.background,
      cardColor: c.surface,
      dividerColor: c.border,
      hintColor: c.textSubtle,
      disabledColor: c.textDisabled,
      focusColor: c.accent.withValues(alpha: 0.2),
      hoverColor: c.surfaceMuted,
      highlightColor: Colors.transparent,
      splashColor: c.surfaceMuted,
      splashFactory: InkRipple.splashFactory,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      extensions: [c],
      iconTheme: IconThemeData(color: c.text, size: 22),
      primaryIconTheme: IconThemeData(color: c.onAccent, size: 22),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarThemeData(
        backgroundColor: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.scrolledUnder) ? c.surface : c.background,
        ),
        foregroundColor: c.text,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 2,
        shadowColor: Colors.transparent,
        centerTitle: false,
        titleSpacing: UiSpace.page,
        toolbarHeight: 64,
        systemOverlayStyle: overlay,
        titleTextStyle: text.headlineSmall,
        iconTheme: IconThemeData(color: c.text, size: 24),
        actionsIconTheme: IconThemeData(color: c.text, size: 24),
      ),
      cardTheme: CardThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: r(UiRadius.lg)),
      ),
      dividerTheme: DividerThemeData(color: c.border, thickness: 1, space: 1),
      // Fields: Material 3 outlined style. Page-colored fill, 1 px outline,
      // 2 px accent when focused, danger when invalid. 48 high, radius 12.
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: c.background,
        constraints: const BoxConstraints(minHeight: 48),
        hoverColor: Colors.transparent,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        hintStyle: text.bodyMedium!.copyWith(color: c.textSubtle),
        labelStyle: text.bodyMedium!.copyWith(color: c.textSubtle),
        floatingLabelStyle: text.labelSmall!.copyWith(color: c.accent, fontWeight: FontWeight.w500),
        helperStyle: text.bodySmall,
        errorStyle: text.bodySmall!.copyWith(color: c.danger),
        prefixIconColor: c.textSubtle,
        suffixIconColor: c.textSubtle,
        border: inputBorder(c.borderStrong),
        enabledBorder: inputBorder(c.borderStrong),
        disabledBorder: inputBorder(c.border),
        focusedBorder: inputBorder(c.accent, 2),
        errorBorder: inputBorder(c.danger),
        focusedErrorBorder: inputBorder(c.danger, 2),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.accent,
        selectionColor: c.accent.withValues(alpha: 0.25),
        selectionHandleColor: c.accent,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.accent,
          foregroundColor: c.onAccent,
          disabledBackgroundColor: disabledFill,
          disabledForegroundColor: c.textDisabled,
          minimumSize: controlSize,
          padding: controlPadding,
          shape: controlShape,
          textStyle: label,
          elevation: 0,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: c.accent,
          foregroundColor: c.onAccent,
          disabledBackgroundColor: disabledFill,
          disabledForegroundColor: c.textDisabled,
          minimumSize: controlSize,
          padding: controlPadding,
          shape: controlShape,
          textStyle: label,
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
      ),
      // Outline button: 1 px outline, regular label.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
              foregroundColor: c.text,
              disabledForegroundColor: c.gray(3),
              minimumSize: controlSize,
              padding: controlPadding,
              shape: controlShape,
              textStyle: regular,
            ).copyWith(
              side: WidgetStateProperty.resolveWith(
                (s) => BorderSide(color: s.contains(WidgetState.disabled) ? c.gray(3) : c.borderStrong),
              ),
            ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.accent,
          disabledForegroundColor: c.textDisabled,
          minimumSize: const Size(48, 40),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          shape: controlShape,
          textStyle: label,
        ),
      ),
      // Icon buttons are 48 px circles.
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: c.text,
          disabledForegroundColor: c.textDisabled,
          minimumSize: const Size(48, 48),
          iconSize: 22,
          shape: const CircleBorder(),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: c.accent,
        foregroundColor: c.onAccent,
        elevation: 2,
        focusElevation: 3,
        hoverElevation: 4,
        highlightElevation: 2,
        shape: RoundedRectangleBorder(borderRadius: r(UiRadius.lg)),
        extendedTextStyle: label,
      ),
      // Segmented control: Material 3 pill track with tonal selected segment.
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: c.background,
          foregroundColor: c.text,
          selectedBackgroundColor: c.accentSoft,
          selectedForegroundColor: c.onAccentSoft,
          side: BorderSide(color: c.borderStrong),
          shape: pill,
          textStyle: label,
        ),
      ),
      // Chips: Google Material 3 rounded-rectangle chips (radius 8), tonal fill when selected.
      chipTheme: ChipThemeData(
        backgroundColor: c.background,
        selectedColor: c.accentSoft,
        disabledColor: c.surface,
        checkmarkColor: c.onAccentSoft,
        deleteIconColor: c.textMuted,
        labelStyle: label.copyWith(color: c.text),
        secondaryLabelStyle: label.copyWith(color: c.onAccentSoft),
        side: BorderSide(color: c.border),
        shape: RoundedRectangleBorder(borderRadius: r(UiRadius.sm)),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        labelPadding: const EdgeInsets.symmetric(horizontal: 6),
        showCheckmark: true,
      ),
      // Checkbox: 20 px, radius 6, gray-2 fill with gray-4 outline; Primary when on.
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: r(UiRadius.xs)),
        side: WidgetStateBorderSide.resolveWith(
          (s) => s.contains(WidgetState.selected) ? BorderSide.none : BorderSide(color: c.borderStrong),
        ),
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.disabled)
              ? (s.contains(WidgetState.selected) ? c.textDisabled : c.gray(2))
              : s.contains(WidgetState.selected)
              ? c.accent
              : c.gray(2),
        ),
        checkColor: WidgetStatePropertyAll(c.onAccent),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.disabled)
              ? c.textDisabled
              : s.contains(WidgetState.selected)
              ? c.accent
              : c.borderStrong,
        ),
        backgroundColor: WidgetStatePropertyAll(c.gray(2)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.onAccent : c.borderStrong,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.disabled)
              ? c.gray(2)
              : s.contains(WidgetState.selected)
              ? c.accent
              : c.surface,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Colors.transparent : c.borderStrong,
        ),
        trackOutlineWidth: const WidgetStatePropertyAll(2),
        thumbIcon: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Icon(Icons.check_rounded, size: 15, color: c.accent) : null,
        ),
      ),
      // Slider: 4 px gray-3 track filled with Primary, 20 px Primary thumb.
      sliderTheme: SliderThemeData(
        activeTrackColor: c.accent,
        inactiveTrackColor: c.gray(3),
        thumbColor: c.accent,
        overlayColor: c.accentSoft,
        valueIndicatorColor: c.surfaceInverse,
        valueIndicatorTextStyle: text.labelMedium!.copyWith(color: c.onSurfaceInverse),
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10, elevation: 2, pressedElevation: 3),
        trackShape: const RoundedRectSliderTrackShape(),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 18),
        tickMarkShape: SliderTickMarkShape.noTickMark,
        showValueIndicator: ShowValueIndicator.onlyForDiscrete,
      ),
      // Progress bar: 6 px rounded, Primary fill on a gray-3 track.
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.accent,
        linearTrackColor: c.gray(3),
        circularTrackColor: Colors.transparent,
        linearMinHeight: 6,
        borderRadius: r(UiRadius.full),
        // ignore: deprecated_member_use
        year2023: true,
      ),
      // List rows: 52 high, regular title, Overlay on hover, soft Primary
      // when selected.
      listTileTheme: ListTileThemeData(
        iconColor: c.textMuted,
        textColor: c.text,
        titleTextStyle: text.bodyMedium,
        subtitleTextStyle: text.bodySmall!.copyWith(color: c.textSubtle),
        leadingAndTrailingTextStyle: text.bodyMedium!.copyWith(color: c.textSubtle),
        contentPadding: const EdgeInsets.symmetric(horizontal: UiSpace.page),
        minVerticalPadding: 8,
        minTileHeight: 52,
        horizontalTitleGap: 14,
        minLeadingWidth: 20,
        dense: false,
        visualDensity: VisualDensity.standard,
        shape: const RoundedRectangleBorder(),
        selectedColor: c.onAccentSoft,
        selectedTileColor: c.accentSoft,
      ),
      // Dialog: raised surface, radius 32, H3 title, muted text.
      dialogTheme: DialogThemeData(
        backgroundColor: c.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: r(UiRadius.xl)),
        titleTextStyle: text.headlineSmall,
        contentTextStyle: text.bodyMedium!.copyWith(color: c.textMuted),
        barrierColor: c.scrim,
        insetPadding: const EdgeInsets.symmetric(horizontal: UiSpace.xl, vertical: UiSpace.xl),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surfaceRaised,
        modalBackgroundColor: c.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        modalElevation: 0,
        modalBarrierColor: c.scrim,
        showDragHandle: true,
        dragHandleColor: c.gray(4),
        dragHandleSize: const Size(40, 5),
        shape: RoundedRectangleBorder(borderRadius: UiRadius.top(UiRadius.xl)),
        clipBehavior: Clip.antiAlias,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: c.surfaceInverse,
        contentTextStyle: text.bodyMedium!.copyWith(color: c.onSurfaceInverse),
        actionTextColor: c.accent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: r(UiRadius.lg)),
        insetPadding: const EdgeInsets.fromLTRB(UiSpace.lg, 0, UiSpace.lg, UiSpace.lg),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: c.surfaceInverse, borderRadius: r(UiRadius.sm)),
        textStyle: text.bodySmall!.copyWith(color: c.onSurfaceInverse),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        waitDuration: const Duration(milliseconds: 400),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: c.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: Colors.black.withValues(alpha: dark ? 0.6 : 0.15),
        shape: RoundedRectangleBorder(borderRadius: r(UiRadius.md)),
        textStyle: text.bodyMedium,
        labelTextStyle: WidgetStatePropertyAll(text.bodyMedium),
        menuPadding: const EdgeInsets.symmetric(vertical: UiSpace.sm),
      ),
      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(c.surfaceRaised),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          elevation: const WidgetStatePropertyAll(8),
          shadowColor: WidgetStatePropertyAll(Colors.black.withValues(alpha: dark ? 0.6 : 0.15)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: r(UiRadius.md))),
          padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: UiSpace.sm)),
        ),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: text.bodyMedium,
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(c.surfaceRaised),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: r(UiRadius.lg))),
        ),
      ),
      // Bottom navigation: Google Material 3 tonal surface with accentSoft active pill.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 72,
        indicatorColor: c.accentSoft,
        indicatorShape: pill,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(size: 22, color: s.contains(WidgetState.selected) ? c.onAccentSoft : c.textMuted),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => text.labelSmall!.copyWith(
            fontWeight: s.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w500,
            color: s.contains(WidgetState.selected) ? c.text : c.textMuted,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: c.background,
        indicatorColor: c.accentSoft,
        indicatorShape: pill,
        selectedIconTheme: IconThemeData(color: c.onAccentSoft, size: 22),
        unselectedIconTheme: IconThemeData(color: c.textMuted, size: 22),
        selectedLabelTextStyle: text.labelSmall!.copyWith(color: c.text, fontWeight: FontWeight.w600),
        unselectedLabelTextStyle: text.labelSmall!.copyWith(color: c.textMuted),
      ),
      navigationDrawerTheme: NavigationDrawerThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: c.accentSoft,
        indicatorShape: pill,
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        scrimColor: c.scrim,
        shape: const RoundedRectangleBorder(),
      ),
      // Tabs: Google Material 3 primary tabs with Google Blue label and rounded indicator.
      tabBarTheme: TabBarThemeData(
        labelColor: c.accent,
        unselectedLabelColor: c.textMuted,
        labelStyle: label,
        unselectedLabelStyle: label.copyWith(fontWeight: FontWeight.w400),
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(color: c.accent, width: 3),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
        ),
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: c.border,
        dividerHeight: 1,
        labelPadding: const EdgeInsets.symmetric(horizontal: UiSpace.lg),
        overlayColor: WidgetStatePropertyAll(c.accent.withValues(alpha: 0.08)),
        tabAlignment: TabAlignment.start,
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: c.danger,
        textColor: c.onDanger,
        textStyle: text.labelSmall!.copyWith(fontWeight: FontWeight.w400),
      ),
      searchBarTheme: SearchBarThemeData(
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(c.surface),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        side: const WidgetStatePropertyAll(BorderSide.none),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: r(UiRadius.full))),
        hintStyle: WidgetStatePropertyAll(text.bodyMedium!.copyWith(color: c.textSubtle)),
        textStyle: WidgetStatePropertyAll(text.bodyMedium),
        constraints: const BoxConstraints(minHeight: 48),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: c.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: c.surfaceRaised,
        headerForegroundColor: c.text,
        shape: RoundedRectangleBorder(borderRadius: r(UiRadius.xl)),
        dayShape: const WidgetStatePropertyAll(CircleBorder()),
        todayBorder: BorderSide(color: c.accent),
        rangeSelectionBackgroundColor: c.accentSoft,
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: c.surfaceRaised,
        shape: RoundedRectangleBorder(borderRadius: r(UiRadius.xl)),
        dialBackgroundColor: c.surfaceMuted,
        hourMinuteColor: c.surfaceMuted,
        dayPeriodColor: c.accentSoft,
      ),
      // Accordion: gray-6 title when closed, foreground when open, Overlay
      // rules above and below.
      expansionTileTheme: ExpansionTileThemeData(
        iconColor: c.text,
        collapsedIconColor: c.textMuted,
        textColor: c.text,
        collapsedTextColor: c.textMuted,
        shape: Border(
          top: BorderSide(color: c.border),
          bottom: BorderSide(color: c.border),
        ),
        collapsedShape: Border(top: BorderSide(color: c.border)),
        tilePadding: const EdgeInsets.symmetric(horizontal: UiSpace.page),
        childrenPadding: const EdgeInsets.fromLTRB(UiSpace.page, 0, UiSpace.page, UiSpace.lg),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(c.gray(4)),
        radius: const Radius.circular(UiRadius.full),
        thickness: const WidgetStatePropertyAll(4),
      ),
      bottomAppBarTheme: BottomAppBarThemeData(color: c.background, surfaceTintColor: Colors.transparent, elevation: 0),
    );
  }
}
