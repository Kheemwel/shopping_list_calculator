# 🎨 UI/UX Specification

**App:** Shopping List Calculator  
**Version:** 1.1.0  
**Design Style:** Custom Glassmorphism · Neumorphism (M3 used as structural scaffold only — see §1.0)  
**Primary Color:** Blue (`#0061A4` seed, selectable)  
**Assets:** Emoji-only icons  

---

## 1. Design System

### 1.0 Role of Material 3

> **Why keep M3 if the look is fully custom?**
>
> Material 3 is retained **only as a structural scaffold** — not for its visual aesthetic. Specifically:
>
> | M3 provides (kept) | Replaced by custom style |
> |---|---|
> | Widget system — `Scaffold`, `Dialog`, `FAB`, `AppBar`, `BottomSheet`, `Buttons` | — |
> | Typography scale — `titleLarge`, `bodyMedium`, etc. | — |
> | Color role tokens — `primary`, `secondary`, `error`, `surface`, etc. | — |
> | Spacing, shape, and motion infrastructure | — |
> | Surface/card rendering | ✅ Overridden — glass `BackdropFilter` or neuro `BoxDecoration` shadows |
> | Background rendering | ✅ Overridden — gradient or solid neuro base |
> | Elevation/shadow system | ✅ Overridden — replaced by neuro twin-shadow or glass blur |
>
> In short: **M3 = the bones. Glass/Neuro = the skin.** Every widget's _structure_ comes from M3; every widget's _surface appearance_ is overridden by the custom theme layer.

### 1.1 Color Palette

| Role | Token | Example Usage |
|---|---|---|
| Primary | `colorScheme.primary` | FAB, active buttons |
| Primary Container | `colorScheme.primaryContainer` | Card highlights, chips |
| Surface | `colorScheme.surface` | Screen backgrounds |
| Surface Variant | `colorScheme.surfaceVariant` | Card backgrounds |
| On Primary | `colorScheme.onPrimary` | Text/icons on primary |
| Error | `colorScheme.error` | Overspent budget indicator |
| Outline | `colorScheme.outline` | Borders, dividers |

**Glassmorphism Tokens (custom):**

```dart
// lib/core/theme/app_theme.dart
const kGlassOpacity     = 0.15;  // Container fill opacity
const kGlassBlur        = 12.0;  // BackdropFilter sigma
const kGlassBorderWidth = 1.2;   // Border width
const kGlassBorderColor = Color(0x33FFFFFF);  // White at 20% opacity
```

**Neumorphism Tokens (custom — NEW v1.1):**

```dart
// lib/core/theme/app_theme.dart
// Light Neumorphism
const kNeuLightBg         = Color(0xFFE0E5EC);  // Soft off-white base
const kNeuShadowLight     = Color(0xFFFFFFFF);  // Highlight shadow
const kNeuShadowDark      = Color(0xFFA3B1C6);  // Dark shadow
const kNeuBlurRadius      = 15.0;
const kNeuSpreadRadius    = 1.0;
const kNeuBorderRadius    = 16.0;

// Dark Neumorphism
const kNeuDarkBg          = Color(0xFF1E2128);  // Dark charcoal base
const kNeuDarkShadowLight = Color(0xFF2A2E38);  // Lighter lift
const kNeuDarkShadowDark  = Color(0xFF14161C);  // Deeper shadow
```

### 1.3 Color Schemes (NEW v1.1)

Single-color schemes are generated with `ColorScheme.fromSeed(seedColor: primary)`.

Dual-color schemes combine **two independent `ColorScheme.fromSeed()` results**: the `primary`/`primaryContainer`/`onPrimary*` roles are taken from the first color's scheme, and the `secondary`/`secondaryContainer`/`tertiary`/`onSecondary*` roles are taken from the second color's scheme. This creates a true two-tone palette — not a single blended seed.

```dart
// Example: Blue-Green dual scheme
final blueScheme  = ColorScheme.fromSeed(seedColor: const Color(0xFF0061A4), brightness: brightness);
final greenScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF146B3A), brightness: brightness);

final dualScheme = blueScheme.copyWith(
  secondary:          greenScheme.primary,
  secondaryContainer: greenScheme.primaryContainer,
  onSecondary:        greenScheme.onPrimary,
  onSecondaryContainer: greenScheme.onPrimaryContainer,
  tertiary:           greenScheme.secondary,
  tertiaryContainer:  greenScheme.secondaryContainer,
);
```

The active scheme ID is stored in `AppPreferencesModel` (ObjectBox) and applied to `MaterialApp.theme` / `MaterialApp.darkTheme`.

| ID | Name | Primary Color | Secondary Color |
|---|---|---|---|
| 1 | **Blue** _(default)_ | Blue `#0061A4` | — (monochrome) |
| 2 | **Purple** | Purple `#6750A4` | — (monochrome) |
| 3 | **Green** | Green `#146B3A` | — (monochrome) |
| 4 | **Red** | Red `#B3261E` | — (monochrome) |
| 5 | **Orange** | Orange `#C84B00` | — (monochrome) |
| 6 | **Yellow** | Amber `#C58A00` | — (monochrome) |
| 7 | **Blue-Green** | Blue `#0061A4` | Green `#146B3A` |
| 8 | **Blue-Purple** | Blue `#0061A4` | Purple `#6750A4` |
| 9 | **Blue-Red** | Blue `#0061A4` | Red `#B3261E` |
| 10 | **Blue-Orange** | Blue `#0061A4` | Orange `#C84B00` |
| 11 | **Blue-Yellow** | Blue `#0061A4` | Amber `#C58A00` |

### 1.4 Typography

| Style | Usage |
|---|---|
| `titleLarge` | Screen titles (top bar) |
| `titleMedium` | List/item names |
| `bodyLarge` | Prices, amounts |
| `bodyMedium` | Dates, secondary info |
| `labelLarge` | Button labels |
| `labelMedium` | Currency unit labels, tags |

### 1.5 Spacing

```dart
// lib/core/theme/app_spacing.dart
const kSpaceXS = 4.0;
const kSpaceSM = 8.0;
const kSpaceMD = 16.0;
const kSpaceLG = 24.0;
const kSpaceXL = 32.0;
```

### 1.6 Border Radius

| Element | Radius |
|---|---|
| Cards | 16 dp |
| Dialogs / Bottom Sheets | 28 dp |
| Buttons (FilledButton) | Fully rounded (Stadium) |
| Bottom Summary Bar | 20 dp top corners |

---

## 2. Screen Specifications

---

### 2.1 Home Screen

**Route:** `/`

**Purpose:** Entry point. Displays all shopping lists.

#### Layout

```
┌─────────────────────────────────────────────┐
│  🛒 My Lists          [🌙] [✨] [🎨]        │  ← Large Top App Bar (M3)
│                        ↑    ↑    ↑           │
│                     Dark  Style Color        │
│                    Toggle Toggle Picker      │
├─────────────────────────────────────────────┤
│                                             │
│  ┌── Glass / Neuro Card ────────────────┐   │
│  │ 🛍️  Weekly Groceries               │   │
│  │     Feb 26, 2026                      │   │
│  │ ------------------------------------- │   │
│  │ Budget: ₱ 1,000.00                    │   │
│  │ Total Expenses: ₱ 450.00              │   │
│  └─────────────────────────────────────┘   │
│                                             │
│  ┌── Glass / Neuro Card ────────────────┐   │
│  │ 🧴  Toiletries                      │   │
│  │     Feb 24, 2026                      │   │
│  │ ------------------------------------- │   │
│  │ Budget: $ 50.00                       │   │
│  │ Total Expenses: $ 25.00               │   │
│  └─────────────────────────────────────┘   │
│                                             │
│  (Empty state when no lists)                │
│  🛒  No lists yet.                          │
│  Tap + to create your first list.           │
│                                             │
│                             [  +  ]         │  ← FAB
└─────────────────────────────────────────────┘
```

**Top Bar Action Buttons (NEW v1.1):**

| Button | Icon (Light) | Icon (Dark) | Behavior |
|---|---|---|---|
| Theme Mode Toggle | 🌙 (switch to Dark) | ☀️ (switch to Light) | Toggles `ThemeMode`. Default: Light. |
| Aesthetic Toggle | ✨ (Glassmorphism active) | 🪨 (Neumorphism active) | Cycles aesthetic style. Default: Glass. |
| Color Scheme Picker | 🎨 | 🎨 | Opens **Appearance Settings** bottom sheet. |

#### Component Details

**Shopping List Card (`ShoppingListCard`)**

| Element | Detail |
|---|---|
| Emoji | Large size (~32 dp), left side |
| Name | `titleMedium`, truncated to 1 line |
| Date | `bodyMedium`, muted color (`colorScheme.onSurfaceVariant`) |
| Divider | Thin `Divider` widget separating header from financial summary |
| Budget | `labelMedium` label + `bodyLarge` value, left-aligned |
| Total Expenses | `labelMedium` label + `bodyLarge` value, left-aligned; shown in `colorScheme.error` when expenses exceed budget |
| Background | Glassmorphism container with `BackdropFilter` |
| Corner Radius | 16 dp |
| Swipe Action | Right-to-left swipe reveals 🗑️ delete tile (red background) |
| On Tap | Navigate to `/list/:id` |

**Add Shopping List Dialog (`AddListDialog`)**

Triggered by: FAB tap.

| Field | Widget | Validation |
|---|---|---|
| Emoji | Tappable emoji display → opens `EmojiSelector` | Required (default: 🛒) |
| Name | `TextField` | Required, max 40 chars |
| Budget | `TextField` (number keyboard) | Required, ≥ 0 |
| Unit | Tappable chip → opens `UnitSelector` | Required (default: ₱) |

Buttons: `Cancel` (TextButton) · `Save` (FilledButton)

**Behavior on Save:** List is written to ObjectBox → `go_router` pushes `/list/:newId`.

---

### 2.2 Shopping List Screen

**Route:** `/list/:id`

**Purpose:** Shows all items in a list. Manage items and track budget.

#### Layout

```
┌─────────────────────────────────────┐
│  ← Weekly Groceries                 │  ← Top App Bar: Back + List Name
├─────────────────────────────────────┤
│                                     │
│  ┌── Glass Card ────────────────┐   │
│  │ 🥦  Broccoli         ₱ 45.00 │   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌── Glass Card ────────────────┐   │
│  │ 🥚  Eggs             ₱ 90.00 │   │
│  └──────────────────────────────┘   │
│                                     │
│                                     │
│                         [  +  ]     │  ← FAB
├─────────────────────────────────────┤
│  Budget   ₱ 500   Spent ₱ 135       │  ← Bottom Summary Bar
│  Remaining        ₱ 365  ✅         │
└─────────────────────────────────────┘
```

#### Component Details

**Item Card (`ItemCard`)**

| Element | Detail |
|---|---|
| Emoji | Medium size (~24 dp), left side |
| Name | `titleMedium` |
| Price | `bodyLarge`, right-aligned, shows currency unit |
| Long Press | Opens `EditItemDialog` pre-filled with current values |
| Swipe | Right-to-left → 🗑️ delete with confirmation |

**Budget Summary Bar (`BudgetSummaryBar`)**

| Element | Detail |
|---|---|
| Budget | Static value set at list creation |
| Spent | Sum of all item prices (live) |
| Remaining | Budget − Spent |
| Color | Remaining shows in `colorScheme.error` (red) when negative |
| Background | Frosted glass panel with top rounded corners (20 dp) |

**Add Item Dialog (`AddItemDialog`)**

Triggered by: FAB tap.

| Field | Widget | Validation |
|---|---|---|
| Emoji | Tappable → opens `EmojiSelector` | Required (default: 📦) |
| Name | `TextField` | Required, max 40 chars |
| Price | `TextField` (decimal keyboard) | Required, ≥ 0 |

Buttons: `Cancel` (TextButton) · `Save` (FilledButton)

**Edit Item Dialog (`EditItemDialog`)**

Same layout as `AddItemDialog`, pre-populated with existing item data.

---

### 2.3 Unit Selector

**Presentation:** `showModalBottomSheet` — rounded top corners (28 dp).

**Purpose:** Let the user select a currency symbol.

#### Layout

```
┌────────────────────────────────────────┐
│  Select Currency                       │
│                                        │
│  ┌──┐ ┌──┐ ┌──┐ ┌──┐ ┌──┐ ┌──┐       │
│  │₱ │ │$ │ │€ │ │£ │ │¥ │ │₩ │  ...  │
│  └──┘ └──┘ └──┘ └──┘ └──┘ └──┘       │
│                                        │
│  ┌──────────────────────────────────┐  │
│  │  ✏️  Type custom unit…            │  │
│  └──────────────────────────────────┘  │
│                                        │
└────────────────────────────────────────┘
```

**Preset Units:**

```dart
// lib/core/utils/currency_presets.dart
const List<String> kCurrencyPresets = [
  '₱', // Philippine Peso
  '\$', // US Dollar
  '€', // Euro
  '£', // British Pound
  '¥', // Japanese Yen / Chinese Yuan
  '₩', // South Korean Won
  '₹', // Indian Rupee
  'kr', // Swedish / Norwegian Krona
  'Fr', // Swiss Franc
  'R',  // South African Rand
];
```

- Tapping a preset tile selects it and closes the sheet.
- Tapping "Custom" reveals an inline `TextField`. Pressing Done (keyboard) or a confirm button selects the typed value.

---

### 2.4 Emoji Selector

**Presentation:** Full-screen page or large modal sheet.

**Purpose:** Browse and pick an emoji for a list or item.

#### Layout

```
┌──────────────────────────────────────────┐
│  🔍  Search emoji…                        │  ← Search bar (emoji-only filter)
├──────────────────────────────────────────┤
│                                          │
│  😀 😁 😂 🤣 😃 😄 😅 😆 😉 😊 😋 😎   │
│  😍 🥰 😘 😗 😙 🥲 😚 ☺️ 🙂 🤗 🤩 🤔  │
│  ...                                     │
│  (GridView, 8–10 columns)                │
│                                          │
└──────────────────────────────────────────┘
```

**Behavior:**

- Displays emojis in a `GridView` (8+ columns for compact display).
- Search bar accepts Unicode emoji characters or text names (e.g., "smile") and filters the grid.
- Tapping any emoji immediately returns it to the caller (dialog/screen), no confirm needed.
- Data source: a static list bundled in `lib/core/utils/emoji_data.dart`.

---

### 2.5 Appearance Settings (NEW v1.1)

**Presentation:** `showModalBottomSheet` — rounded top corners (28 dp).

**Triggered by:** 🎨 Color Scheme Picker button in the top bar.

**Purpose:** Let the user choose their color scheme, toggle theme mode, and switch aesthetic style from one convenient panel.

#### Layout

```
┌────────────────────────────────────────────────┐
│  ⎯⎯  (drag handle)                             │
│  🎨  Appearance                                │
│                                                │
│  Theme Mode                                    │
│  ┌─────────────────────────────────────────┐  │
│  │  ☀️  Light          🌙  Dark             │  │  ← SegmentedButton
│  └─────────────────────────────────────────┘  │
│                                                │
│  Aesthetic Style                               │
│  ┌─────────────────────────────────────────┐  │
│  │  ✨  Glassmorphism   🪨  Neumorphism     │  │  ← SegmentedButton
│  └─────────────────────────────────────────┘  │
│                                                │
│  Color Scheme                                  │
│  ● ○ ○ ○ ○ ○ ○ ○ ○ ○ ○                        │  ← Color dot chips (11)
│  Blue                                          │  ← Label of selected chip
│                                                │
└────────────────────────────────────────────────┘
```

#### Component Details

**Theme Mode Row**

| Element | Detail |
|---|---|
| Widget | `SegmentedButton<ThemeMode>` |
| Segments | ☀️ Light · 🌙 Dark |
| Default | Light |
| On change | Calls `appPreferencesNotifier.setThemeMode()`, persists to ObjectBox, rebuilds `MaterialApp` |

**Aesthetic Style Row**

| Element | Detail |
|---|---|
| Widget | `SegmentedButton<AestheticStyle>` |
| Segments | ✨ Glassmorphism · 🪨 Neumorphism |
| Default | Glassmorphism |
| On change | Calls `appPreferencesNotifier.setAestheticStyle()`, persists to ObjectBox, rebuilds cards |

**Color Scheme Row**

| Element | Detail |
|---|---|
| Widget | Horizontal `Wrap` of 11 `ChoiceChip` widgets, each showing a filled color circle |
| Chip size | 40 × 40 dp |
| Selected state | Chip shows a ✔ checkmark overlay |
| Label | Name of selected scheme shown below row |
| Default | Blue (chip 1) |
| On tap | Calls `appPreferencesNotifier.setColorScheme()`, persists to ObjectBox → `MaterialApp` re-seeds `ColorScheme` |

---

## 3. User Flows

### 3.1 Create a Shopping List

```mermaid
flowchart TD
    A([Home Screen]) --> B[Tap FAB]
    B --> C[Add Shopping List Dialog opens]
    C --> D{All fields valid?}
    D -- No --> E[Show inline validation errors]
    E --> C
    D -- Yes --> F[Tap Save]
    F --> G[List saved to ObjectBox]
    G --> H[Navigate to Shopping List Screen]
```

### 3.2 Add an Item to a List

```mermaid
flowchart TD
    A([Shopping List Screen]) --> B[Tap FAB]
    B --> C[Add Item Dialog opens]
    C --> D{All fields valid?}
    D -- No --> E[Show inline validation errors]
    E --> C
    D -- Yes --> F[Tap Save]
    F --> G[Item saved to ObjectBox]
    G --> H[Item appears in list]
    H --> I[Bottom bar totals update]
```

### 3.3 Delete a Shopping List

```mermaid
flowchart TD
    A([Home Screen]) --> B[Swipe list card left]
    B --> C[Delete confirm dialog]
    C -- Cancel --> A
    C -- Confirm --> D[List + all items deleted from ObjectBox]
    D --> E[Card animates out of list]
```

---

## 4. Animations & Micro-interactions

| Trigger | Animation |
|---|---|
| List card appears | Fade + slide in from bottom (staggered on first load) |
| Item appears in list | Fade + slide in from right |
| Swipe-to-delete | Reveals red background as user drags |
| Dialog open/close | M3 standard enter/exit transition |
| Remaining budget goes negative | Color transition from `onSurface` → `error` |
| FAB | Scale-in on screen load |
| Theme mode toggle | `AnimatedSwitcher` cross-fade of app background and cards (300 ms) |
| Aesthetic style toggle | `AnimatedSwitcher` cross-fade between Glass and Neuro card styles (300 ms) |
| Color scheme change | `AnimatedTheme` smooth transition of all color-dependent surfaces (400 ms) |

---

## 5. Empty States

| Screen | Empty State UI |
|---|---|
| Home Screen (no lists) | 🛒 large emoji, "No lists yet." subtitle, "Tap + to get started." body text |
| Shopping List Screen (no items) | 📦 large emoji, "Your list is empty." subtitle, "Tap + to add items." body text |

---

## 6. Error & Edge Cases

| Scenario | Behavior |
|---|---|
| Budget = 0 | Allowed. Remaining immediately shows spent amount in red. |
| Item price = 0 | Allowed (e.g., free item placeholder). |
| Very long name (>40 chars) | Text field character limit enforced; no overflow. |
| Custom currency unit (empty) | Validation prevents saving until at least 1 character is entered. |
| Deleting a list with many items | All child items cascade-deleted via ObjectBox relation. |
