# Google UI design system (theme 6)

The design spec for every app in this workspace, based on **Google Pixel / Material 3 Expressive**: crisp white and cool tonal surfaces (`#F0F4F9` light, `#131314` / `#1E1F20` dark), Google Blue accent (`#1A73E8` light, `#A8C7FA` dark), bundled offline Google Sans + Google Sans Code typography, segmented settings cards (20 dp outer / 4 dp inner corners with 2 dp gaps), 64 dp scroll-under tonal app bars, tonal active indicator pills, 16 dp cards and FABs, and 28 dp sheets and dialogs.

Change a value here first, then in `lib/src/foundation/`, then verify in `example/`.

## 1. Principles

- **Clean surfaces.** White page canvas (`#FFFFFF`) paired with cool tonal container surfaces (`#F0F4F9`) in light mode; `#131314` canvas with `#1E1F20` / `#282A2C` surfaces in dark mode.
- **Tonal selection.** Active navigation destinations, chips, segments, and list rows use `accentSoft` with high-contrast `onAccentSoft` text and icons. Primary CTAs and FABs use solid Google Blue (`accent`).
- **Google color.** Google Blue `#1A73E8` is the default brand accent. Status colors follow Google's palette (Green `#1E8E3E`, Yellow `#F9AB00`, Red `#D93025`, Blue `#1A73E8`).
- **Material 3 geometry.** 4 / 8 / 12 / 16 / 28 / full corner radii: 8 dp chips, 12 dp outlined fields, 16 dp cards and FABs, 28 dp dialogs and sheets, full pills for buttons and navigation indicators.
- **Google Sans type (offline bundled).** Subsetted Google Sans (400, 500, 600, 700, Latin + Devanagari) and Google Sans Code (400, 500) bundled directly in `theme/assets/fonts/` for zero-network instant rendering.

## 2. Color (`ui_colors.dart`)

### Brand and text

| Token | Light | Dark | Use |
|---|---|---|---|
| `accent` | `#1A73E8` | `#A8C7FA` | primary buttons, FAB, active tab bar, focused field outline, switch/slider |
| `onAccent` | `#FFFFFF` | `#1F1F1F` | text and icons on `accent` |
| `accentSoft` | accent at 14% (`#DFECFC`) | accent at 22% | active nav pill, selected chips/segments/rows, soft buttons |
| `onAccentSoft` | shaded accent (`#0B57D0`) | lightened accent (`#D3E3FD`) | text and icons on `accentSoft` |
| `text` | `#1F1F1F` | `#F1F3F4` | primary text and icons |
| `textMuted` | `#444746` | `#C4C7C5` | secondary text, inactive nav icons |
| `textSubtle` | `#5F6368` | `#9AA0A6` | captions, hints, placeholders |
| `textDisabled` | `#8E918F` | `#5F6368` | disabled controls |

### Surfaces and lines

| Token | Light | Dark | Use |
|---|---|---|---|
| `background` | `#FFFFFF` | `#131314` | page canvas, outlined cards, text fields |
| `surface` | `#F0F4F9` | `#1E1F20` | list groups, bottom nav bar, drawers, tonal containers |
| `surfaceMuted` | `#1F1F1F` at 8% | `#E3E3E3` at 10% | subtle fills, secondary buttons, hover layers |
| `surfaceRaised` | `#FFFFFF` | `#282A2C` | dialogs, sheets, menus, elevated cards |
| `surfaceInverse` | `#303134` | `#E3E3E3` | snackbars, toasts, tooltips, promo banners |
| `border` | `#DADCE0` | `#333537` | hairlines, dividers, outlined cards |
| `borderStrong` | `#8E918F` | `#8E918F` | field outlines, checkbox/radio/switch outlines |

Neutral scale (`gray(1..9)`):
- Light: `#FFFFFF #F0F4F9 #E1E6EE #C4C7C5 #8E918F #5F6368 #444746 #303134 #1F1F1F`
- Dark: `#131314 #1E1F20 #282A2C #444746 #5F6368 #9AA0A6 #C4C7C5 #E3E3E3 #F1F3F4`

### Status

| Status | Solid (light / dark) | Soft fill | On soft (light / dark) |
|---|---|---|---|
| danger | `#D93025` / `#F28B82` | 10% / 20% | `#B3261E` / `#F6AEA9` |
| warning | `#F9AB00` / `#FDD663` | 16% / 20% | `#B06000` / `#FDE293` |
| success | `#1E8E3E` / `#81C995` | 12% / 20% | `#137333` / `#A8DAB5` |
| info | `#1A73E8` / `#8AB4F8` | 10% / 20% | `#174EA6` / `#AECBFA` |

Chart series: accent, Google Green `#1E8E3E`, Google Yellow `#F9AB00`, Google Red `#D93025`, Cyan `#12B5CB`, Purple `#9334E6`, Pink `#E52592`, Slate `#5F6368`.

## 3. Typography (`ui_typography.dart`)

Font: **Google Sans** (Google Fonts), monospace **Google Sans Code**.

| Style | Size / line | Weight |
|---|---|---|
| `displayLarge` | 48 / 56 | 500 |
| `displayMedium` | 40 / 48 | 500 |
| `displaySmall` | 32 / 40 | 500 |
| `headlineLarge` | 28 / 36 | 500 |
| `headlineMedium` | 24 / 32 | 500 |
| `headlineSmall` | 22 / 28 | 500 |
| `titleLarge` | 20 / 26 | 500 |
| `titleMedium` | 16 / 24 | 500 |
| `titleSmall` | 14 / 20 | 500 |
| `bodyLarge` | 16 / 24 | 400 |
| `bodyMedium` | 14 / 20 | 400 |
| `bodySmall` | 12 / 16 | 400, muted |
| `labelLarge` | 14 / 20 | 500 |
| `labelMedium` | 12 / 16 | 500 |
| `labelSmall` | 11 / 16 | 500 |

## 4. Spacing, radius, elevation (`ui_tokens.dart`)

- **Spacing** (4 pt grid): `xxs` 2, `xs` 4, `sm` 8, `md` 12, `lg` 16, `xl` 24, `xxl` 32, `xxxl` 48. **Page margin** `page` = 16.
- **Radius**: `xs` 4, `sm` 8 (chips, tags, tooltips), `md` 12 (fields, option tiles, thumbnails, menus), `lg` 16 (cards, FABs, list groups, banners), `xl` 28 (dialogs, sheets), `full` 999 (buttons, nav indicator pills, segmented controls, avatars).
- **Shadows**: Google neutral `#3C4043` key + ambient elevation layers (`sm`, `md`, `lg`).

## 5. Components

- **Buttons**: Pill `UiButton` (40 / 48 / 56), circular `UiIconButton`, 16 dp squircle `UiFab`.
- **Navigation**: `UiAppBar` (64 dp, Android `arrow_back_rounded`, tonal `surface` on scroll-under); `UiBottomNav` sits on tonal `surface` (no top border rule) with a 64×32 `accentSoft` active indicator pill; `UiSidebar`/`UiDrawer` use full-pill `accentSoft` active rows; `UiTabs` underline uses Google Blue label + 3 px rounded bar.
- **Selection**: 8 dp `UiChip` with tonal `accentSoft` selected state, Material 3 52×32 `UiSwitch` (2 px outline off, checkmark thumb on), `UiSegmentedControl` with tonal active pill.
- **Inputs**: Outlined 12 dp fields with 1 px `borderStrong` outline and 2 px `accent` focused outline; tonal borderless pill `UiSearchField`.
- **Display**: 16 dp `UiCard`; Google Pixel Expressive segmented `UiListGroup` and `UiSliverListGroup` (20 dp outer corners, 4 dp inner corners, 2 dp row gap, 56 dp rows); rounded `UiStatusPill` and `UiTag`.
