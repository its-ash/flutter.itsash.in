# Foundation

The theme, colors, type, and tokens. Every component is built on these. Import one file:

```dart
import 'package:theme/theme.dart';
```

## App setup

### UiApp
A `MaterialApp` with the light and dark themes applied. It starts in light mode at normal text size; a mode and text size the user saved with `UiAppearanceSection` are restored on start and win over the defaults. The text size multiplies the system `TextScaler` below `UiApp` (applied before your own `builder`).

```dart
void main() => runApp(const UiApp(title: 'Notes', home: NotesPage()));
```
- `home` (required), `title`
- `themeMode` (`ThemeMode.light`): the starting mode when there is no controller. Do not pass it in apps: the default is light and the user's saved choice overrides it.
- `accent` (Google Blue `#1A73E8`): your brand color. All other colors stay the same.
- `fontFamily` (Google Sans): a bundled font family to use instead of Google Sans.
- `controller`: a `UiThemeController` to change the mode or accent at runtime.
- `routes`, `onGenerateRoute`, `navigatorKey`, `scaffoldMessengerKey`, `navigatorObservers`, `locale`, `localizationsDelegates`, `supportedLocales`, `builder`
- `UiApp.router(routerConfig: router, ...)` for `go_router` or any `RouterConfig`.

### UiThemeController
Holds the theme mode (default `ThemeMode.light`), `textSize` (`UiTextSize.normal`; `small` / `normal` / `large` / `extraLarge`) and accent. Widgets below `UiApp` can change them. `UiAppearance.load()` / `save(mode)` and `loadTextSize()` / `saveTextSize(size)` read and write the persisted choices (`SharedPreferences` keys `ui_theme_mode`, `ui_text_size`); `UiApp` loads both on start. Use `UiAppearanceSection` in settings instead of calling these.

```dart
final theme = UiThemeController();
UiApp(controller: theme, home: const HomePage());

UiThemeController.of(context)?.toggle(context);        // light <-> dark
UiThemeController.of(context)?.mode = ThemeMode.system;
UiThemeController.of(context)?.accent = Colors.teal;
```

### UiTheme
Builds the `ThemeData` for each mode. Use it if you keep your own `MaterialApp`.

```dart
MaterialApp(theme: UiTheme.light(), darkTheme: UiTheme.dark(), themeMode: ThemeMode.system);
```
- `UiTheme.light({accent, fontFamily})`, `UiTheme.dark({accent, fontFamily})`
- `UiTheme.fromColors(UiColors, {fontFamily})`
- It styles all built-in Material widgets (buttons, fields, switches, sheets, dialogs, nav bars, tabs, and more), so they match the `Ui*` components.

## Colors

### UiColors
The color palette. There are two: `UiColors.light()` and `UiColors.dark()`. Read it with `context.colors`.

```dart
Container(color: context.colors.surface, child: Text('Hi', style: TextStyle(color: context.colors.textMuted)));
```

The full palette with every hex value is in [DESIGN.md](../../DESIGN.md) section 2 (Google UI). It uses a cool-neutral nine-step scale where 1 is the background and 9 the foreground.

| Step | Light | Dark | Used for |
|---|---|---|---|
| 1 | `#FFFFFF` | `#131314` | `background` |
| 2 | `#F0F4F9` | `#1E1F20` | `surface`, list groups, bottom nav |
| 3 | `#E1E6EE` | `#282A2C` | tracks, disabled button fill |
| 4 | `#C4C7C5` | `#444746` | drag handle, scrollbar thumb |
| 5 | `#8E918F` | `#5F6368` | `textDisabled` |
| 6 | `#5F6368` | `#9AA0A6` | `textSubtle` |
| 7 | `#444746` | `#C4C7C5` | `textMuted` |
| 8 | `#303134` | `#E3E3E3` | inverse / strong ink |
| 9 | `#1F1F1F` | `#F1F3F4` | `text` |
| Overlay | `#1F1F1F` at 8% | `#E3E3E3` at 10% | `surfaceMuted` (secondary buttons, hover, stepper). Fields are outlined: page-colored fill with a `borderStrong` outline |

| Role | Colors |
|---|---|
| Surfaces | `background` (page, outlined cards), `surface` (list groups, bottom nav, drawers), `surfaceMuted` (Overlay; translucent), `surfaceRaised` (menus, dialogs, sheets), `surfaceInverse` / `onSurfaceInverse` (promo banner, toasts, tooltips) |
| Lines | `border` (`#DADCE0` / `#333537`), `borderStrong` (`#8E918F`) |
| Text | `text`, `textMuted`, `textSubtle`, `textDisabled` |
| Accent | `accent` (Google Blue `#1A73E8`, `#A8C7FA` in dark), `onAccent`, `accentSoft` (accent at 14% / 22%), `onAccentSoft` |
| Status | `success` `#1E8E3E`, `warning` `#F9AB00`, `danger` `#D93025`, `info` `#1A73E8`, each with `on…`, `…Soft` (translucent), `on…Soft` |
| Other | `scrim`, `shimmerBase`, `shimmerHighlight`, `chart` (8 Google series colors), `chartColor(i)` |

- `gray(n)`: step `n` (1..9) of the scale for the current mode. `UiColors.grayLight` / `grayDark` hold the raw lists; `UiColors.overlay` / `overlayDark` are the Overlay colors.
- `surfaceMutedSolid`: `surfaceMuted` blended over `surface`, for spots that need an opaque color.
- `surfaceMuted`, `accentSoft` and the `…Soft` status colors are translucent, so they read the same on the page, a card or a dialog.
- `tone(UiStatus)` returns a `UiTone` with `color`, `onColor`, `soft`, `onSoft`.
- If you pass an accent, dark mode lightens it when needed so that it stays readable.

### UiStatus
The meaning of a colored element: `neutral`, `accent`, `info`, `success`, `warning`, `danger`. `status.icon` gives a default icon.

```dart
final tone = context.colors.tone(UiStatus.success);
Container(color: tone.soft, child: Icon(UiStatus.success.icon, color: tone.onSoft));
```

## Typography

### UiTypography
The Google UI (Material 3) type ramp: Google Sans from `google_fonts`, weights 400 (body) and 500 (headings, titles, labels). Read it with `context.text`.

| Style | Size / line height |
|---|---|
| `displayLarge` | 48 / 56, 500 |
| `displayMedium` | 40 / 48, 500 |
| `displaySmall` | 32 / 40, 500 (screen titles) |
| `headlineLarge` | 28 / 36, 500 |
| `headlineMedium` | 24 / 32, 500 |
| `headlineSmall` | 22 / 28, 500 (dialog titles) |
| `titleLarge` | 20 / 26, 500 (app bar titles) |
| `titleMedium` | 16 / 24, 500 |
| `titleSmall` | 14 / 20, 500 |
| `bodyLarge` | 16 / 24 |
| `bodyMedium` | 14 / 20 (the default text) |
| `bodySmall` | 12 / 16, muted |
| `labelLarge` | 14 / 20, 500 (buttons, chips) |
| `labelMedium` | 12 / 16, 500 |
| `labelSmall` | 11 / 16, 500 |

- `UiTypography.mono({fontSize, fontWeight, color})`: Google Sans Code with tabular figures, for codes and IDs.
- `UiTypography.useGoogleFonts = false`: uses the platform font, for tests and offline builds.

## Tokens

### UiSpace
Spacing on a 4 pt grid: `xxs` 2, `xs` 4, `sm` 8, `md` 12, `lg` 16, `xl` 24, `xxl` 32, `xxxl` 48, `page` 16 (page side padding).

### UiRadius
Corner radius: `xs` 4 (checkboxes), `sm` 8 (chips, tags, tooltips), `md` 12 (fields, option tiles, thumbnails, menus), `lg` 16 (cards, FABs, promo cards, list groups), `xl` 28 (sheets, dialogs), `full` (buttons, icon buttons, nav pills, segmented controls, steppers, avatars). Helpers: `UiRadius.all(r)`, `UiRadius.top(r)`.

### UiMotion
Durations `fast` 120 ms, `normal` 220 ms, `slow` 360 ms. Curves `standard`, `emphasized`, `bounce`. `context.motion(d)` returns zero when the user asks for reduced motion.

### UiShadows
Three Material elevation shadow levels using Google's `#3C4043` shadow tint in light mode (black in dark mode):

| Level | Getter | Used for |
|---|---|---|
| 1 | `context.shadowSm` | slider thumbs, raised chips |
| 2 | `context.shadowMd` | FABs, menus, popovers, toasts, elevated cards |
| 3 | `context.shadowLg` | dialogs, modal sheets |

`UiShadows.ring(color)`: focus ring around keyboard-focused controls.

### UiSize
Size of a control: `sm` (36), `md` (44, default), `lg` (52). It also gives `.iconSize` (16 / 20 / 22), `.fontSize` (13 / 15 / 17), and `.padding` (14 / 18 / 22). Buttons and icon buttons are 40 / 48 / 56, chips and segments 32 / 40 / 48, fields and steppers 40 / 48 / 56; the full table is in [DESIGN.md](../../DESIGN.md) section 5.

## Layout helpers

### UiBreakpoint
Window size class: `compact` (< 600), `medium` (< 840), `expanded` (< 1200), `large`. Read it with `context.breakpoint`. Use `context.isCompact` for phones.

```dart
final columns = context.responsive(compact: 2, medium: 3, expanded: 4);
```

### UiGap
A gap in a `Row` or `Column`. It uses the direction of the nearest one.

```dart
Row(children: [icon, const UiGap(UiSpace.sm), label]);
```

### UiContext and UiResponsive extensions
`UiContext`: `context.theme`, `context.colors`, `context.text`, `context.isDark`, `context.screenSize`, `context.breakpoint`, `context.isCompact`, `context.shadowSm/Md/Lg`, `context.motion(d)`.
`UiResponsive`: `context.responsive(compact: ..., medium: ..., expanded: ..., large: ...)`.
