# Design System — Open Fashion

> Living document. Updated on every iteration. Currently scoped to the feature-agnostic starter.

## 1. What This Is

The **design system** is the single source of truth for look & feel. All UI in the app is built from four token categories plus a set of reusable SwiftUI components.

The contract with developers:

```swift
Text("NEW ARRIVALS").appStyle(.subTitle)
Color.primary
ImageKey.heart.image
SpacingKey.large.rawValue
```

**No hard-coded hex, no raw font names, no magic numbers in views.** Everything flows through a token.

### Why it's reusable across projects

- Asset **names are keys**. Swap the hex value inside `Assets.xcassets/Colors/*.colorset` or the SVG inside `Icons/*.imageset`, and every consumer updates automatically.
- Semantic code (`ColorKey.background`, `TypographyToken.title`) **never redefines** across projects.

### Layer boundary (feature-agnostic)

| Layer | In scope | Out of scope |
| --- | --- | --- |
| **DesignSystem/** | tokens + reusable UI components | business views (product card, cart, checkout) |
| **App/** | entry point, navigation scaffold | domain models, networking, persistence |
| Business semantics | — | product data, prices, user flows |

## 2. Token Categories

| Token | What it maps to | Source of truth |
| --- | --- | --- |
| `ColorKey` | semantic colors (bg, text, border…) | `Assets.xcassets/Colors/` |
| `ImageKey` | vector icons + logo | `Assets.xcassets/Icons/`, `Logo.imageset` |
| `TypographyToken` | font / size / tracking / case / line height | `Resources/Fonts/` + `AppFont` names |
| `SpacingKey` | spacing scale | code (`DesignSystem.swift`) |
| `CornerRadiusToken` | corner radii | code (`DesignSystem.swift`) |

## 3. Colors

### 3.1 Token table

Semantic value → asset name → light/dark value.

| `ColorKey` | Asset | Light | Dark |
| --- | --- | --- | --- |
| `.primary` | `Primary` | `#DD8560` | `#E59A70` |
| `.primaryDark` | `PrimaryDark` | `#A8715A` | `#C97B55` |
| `.background` | `GrayscaleBackground` | `#F8F0E7` | `#141210` |
| `.surface` | `White` | `#FFFFFF` | `#1E1A17` |
| `.surfaceBright` | `GrayscaleOffWhite` | `#FCFCFC` | `#262019` |
| `.surfaceInput` | `GrayscaleInputBg` | `#F9F9F9` | `#2B2622` |
| `.titleActive` | `GrayscaleTitle` | `#000000` | `#F4EEE5` |
| `.bodyText` | `GrayscaleBody` | `#333333` | `#D8D0C4` |
| `.labelText` | `GrayscaleLabel` | `#555555` | `#A89F8F` |
| `.placeholderText` | `GrayscalePlaceholder` | `#888888` | `#7A725F` |
| `.borderLine` | `GrayscaleBorder` | `#DEDEDE` | `#3B362E` |
| `.dividerLine` | `GrayscaleLine` | `#E0CFBA` | `#332C24` |
| `.iconInk` | `IconInk` | `#14142B` | `#EAE3D6` |
| `.buttonFill` | `ButtonFill` | `#000000` | `#F4EEE5` |
| `.buttonText` | `ButtonText` | `#FCFCFC` | `#141210` |
| *(accent)* | `AccentColor` | `#DD8560` | `#E59A70` |

> **Rules**
> - `surface`, `surfaceBright`, `surfaceInput` = background layers (page / card / input).
> - Button colors are **separate** tokens (`.buttonFill`/`.buttonText`) — do NOT reuse `.titleActive` for button fills: in dark mode it would become a light button with light text.
> - Dark mode is **self-defined** (Figma has no dark values). Keep contrast: text-on-surface must pass 4.5:1.

### 3.2 Usage

```swift
Color.background              // static convenience on Color
ColorKey.bodyText.color       // enum form (for styling / storing)
Text("Hello").foregroundColor(.titleActive)
```

### 3.3 Rebranding

To change the brand color: edit the hex "components" inside
`Assets.xcassets/Colors/Primary.colorset/Contents.json` (light **and** dark appearance). The `ColorKey.primary` key stays. Done.

## 4. Icons

### 4.1 Available icons (`ImageKey`)

| Key | Asset | Key | Asset |
| --- | --- | --- | --- |
| `.menu` | `Menu` | `.voucher` | `Voucher` |
| `.search` | `Search` | `.shipping` | `Shipping` |
| `.shoppingBag` | `ShoppingBag` | `.doorToDoor` | `DoorToDoor` |
| `.heart` | `Heart` | `.doNotBleach` | `DoNotBleach` |
| `.plus` | `Plus` | `.doNotTumbleDry` | `DoNotTumbleDry` |
| `.close` | `Close` | `.doNotWash` | `DoNotWash` |
| `.refresh` | `Refresh` | `.ironLowTemp` | `IronLowTemp` |
| `.tag` | `Tag` | `.truck` | `Truck` |
| `.forwardArrow` | `ForwardArrow` | `.down` | `Down` |
| `.backward` | `Backward` | `.up` | `Up` |
| `.forward` | `Forward` | `.call` | `Call` |
| `.gridView` | `GridView` | `.location` | `Location` |
| `.gallery` | `Gallery` | `.filter` | `Filter` |
| `.listView` | `ListView` | `.exportIcon` | `Export` |
| `.resize` | `Resize` | `.star` | `Star` |
| `.logo` | `Logo` | | |

All icons are **SVG in the asset catalog with `preserves-vector-representation`**, rendered as template images.

### 4.2 Usage

```swift
// raw
ImageKey.heart.image.renderingMode(.template).resizable()
// with tint + sizing helper
someView.appIcon(.heart, size: 24)

// UIKit
ImageKey.heart.uiImage
```

### 4.3 Adding a new icon

1. Export the SVG from Figma into `Assets.xcassets/Icons/`.
2. Create it inside an `.imageset` folder (`Name.imageset/`) with `Contents.json` containing `"properties": { "preserves-vector-representation": true }`.
3. Add a case to `ImageKey` (raw value must equal the imageset folder name, e.g. `ImageKey.cart` → `Cart`).
4. The icon appears automatically in `DesignSystemPreview` (it iterates `ImageKey.allCases`).

## 5. Typography

### 5.1 Tokens

| Token | Font | Size | Tracking | Uppercase | Line height | Purpose |
| --- | --- | --- | --- | --- | --- | --- |
| `.heroAlt` | BodoniModa28pt-BoldItalic | 38 | 1.2 | yes | 44 | hero/display heading |
| `.title` | TenorSans | 18 | 4.0 | yes | 40 | section title |
| `.subTitle` | TenorSans | 14 | 2.0 | yes | 20 | label |
| `.subTitleLarge` | TenorSans | 16 | 2.0 | yes | 24 | large label |
| `.bodyLarge` | TenorSans | 16 | 0 | no | 24 | body |
| `.bodyMedium` | TenorSans | 14 | 0 | no | 24 | body |
| `.bodySmall` | TenorSans | 12 | 0 | no | 18 | secondary |
| `.label` | TenorSans | 12 | 0 | no | 14 | meta text |
| `.caption` | TenorSans | 10 | 0 | no | 12 | micro |
| `.price` | TenorSans | 15 | 0 | no | 24 | prices |
| `.buttonTitle` | TenorSans | 16 | 0 | yes | 24 | buttons |
| `.inputText` | TenorSans | 14 | 0.15 | yes | 24 | inputs |

Tracking reflects Figma em→pt values (e.g. title `0.2222em × 18 ≈ 4pt`).

### 5.2 Usage

```swift
Text("New Arrivals").appStyle(.title)            // all semantics applied at once
Text("Hello").font(TypographyToken.title.font)   // low-level, when needed
```

`.appStyle` applies font + tracking + `textCase(.uppercase)` (if token is uppercase) + line spacing.

### 5.3 Adding / registering a font

1. Drop the `.ttf` into `open-fashion/Resources/Fonts/` (synchronized group → auto-bundled).
2. It is registered automatically at app launch (`FontLoader.registerBundledFonts()` scans recursively).
3. Add its PostScript name as a constant in `AppFont`.
4. Reference it in a `TypographyToken` case.

> PostScript name is what `Font.custom(...)` needs — check it with `fontTools`: `TTFont(f)` → `name.getDebugName(6)`.

## 6. Spacing & Radius

```swift
// 2, 4, 8, 12, 15(card), 16, 20(screen), 24, 32, 48
SpacingKey.small.rawValue          // 8 (base grid step)
SpacingKey.screenInset.rawValue    // 20 (screen content inset)
SpacingKey.cardGap.rawValue        // 15 (gap antar product card)

// 0, 8, 12, 30(tag pill), 999(full)
CornerRadiusToken.tagPill.rawValue // 30
```

Follow the 8px grid. Use `SpacingKey` — never `8.0` inline.

## 7. Components

All components:

- live in `DesignSystem/Components/`,
- are **pure** (take plain values/closure callbacks, no business model types),
- only reference tokens (colors, fonts, spacing),
- ship with a `#Preview`.

### 7.1 `AppButton`

Figma `Button` component set — tone × size × icon.

```swift
AppButton(title: "Checkout", tone: .primary, size: .large, icon: .leading(.shoppingBag)) { /* action */ }
AppButton(title: "Submit", tone: .primary) {}
AppButton(title: "Back to home", tone: .secondary) {}
AppButton(title: "Chat with us", tone: .secondary, size: .small) {}
```

- `Tone`: `.primary` (buttonFill bg / buttonText text), `.secondary` (border only, titleActive text)
- `Size`: `.small` (8/30), `.medium` (12/33), `.large` (full-width 375×56 in height)
- `Icon`: `.none`, `.leading`, `.trailing`, `.both`

### 7.2 `AppTag`

```swift
AppTag(label: "Women", style: .border, showsClose: true) { /* onClose */ }
AppTag(label: "#2021", style: .fill)
```

### 7.3 `AppHeader`

```swift
AppHeader(onMenu: {...}, onSearch: {...}, onBag: {...})
```

Menu left, logo center, search + shopping-bag right. 60pt, `surfaceBright` background.

### 7.4 `AppFooter`

```swift
AppFooter(links: [...], contactLines: [...], copyright: "...")
```

Defaults mirror the Figma footer (About/Contact/Blog, contact lines, copyright).

### 7.5 `BrandLogo`

```swift
BrandLogo(height: 32)   // template-rendered wordmark, uses .iconInk
```

### 7.6 `AppTextField`

Underline input (Figma `Input/Text/Light`): transparent background, hairline bottom border (`borderLine`, turns `primary` when focused).

```swift
AppTextField(placeholder: "Email address", text: $email)
```

### 7.7 `AppSearchField`

Underline search bar (Figma `Searchbox`): leading text, clear pill (appears when text is non-empty), trailing search icon.

```swift
AppSearchField(placeholder: "Dress", text: $query)
```

### 7.8 `AppPagination`

Page number cells (Figma `Page number`): 32×32, active = filled `bodyText`/`surfaceBright`, inactive = `placeholderText` @ 10%, trailing `forward` advance.

```swift
AppPagination(pageCount: 5, currentPage: 2) { page in ... }
```

### 7.9 `AppSizeSelector`

Size pills (Figma `Group 199`): 24px circles, letter center; selected = filled `primary`, unselected = `borderLine` outline.

```swift
AppSizeSelector(sizes: ["S", "M", "L"], selected: selected) { size in ... }
```

### 7.10 `AppQuantityStepper`

Quantity stepper (Figma `Cart` qty group): minus/plus in bordered circles, centered count. Bounded by `minValue`/`maxValue`.

```swift
AppQuantityStepper(quantity: qty, minValue: 0, maxValue: 99) { newQty in ... }
```

### 7.11 `AppRating`

```swift
AppRating(score: 4.8)                     // → "4.8 Ratings" (star tinted primary)
AppRating(score: 4.8, label: "4.8 · 1.2k reviews")
```

### 7.12 `AppSectionHeader`

Layout helper for screen sections: title (+ optional subtitle) with optional trailing action.

```swift
AppSectionHeader(title: "New Arrivals")
AppSectionHeader(title: "You may also like", subtitle: "Handpicked for you", actionTitle: "View all") { ... }
```

### 7.13 Layout modifiers

```swift
view.appCard()            // surface bg + radius + layered Figma-like soft shadow
view.appDivider()         // content + 1px divider line (dividerLine)
```

## 8. Adding New Components (Standard Recipe)

1. Create `DesignSystem/Components/MyComponent.swift`.
2. Parameters are **plain values + closures** — no domain types.
3. Use **only** tokens: `Color.…`, `.appFont(t)`, `SpacingKey.…`, `CornerRadiusToken.…`, `ImageKey.…`.
4. Add a `#Preview` showing every variant/state.
5. Register the component in `DesignSystemPreview` (add a section under *Components*).
6. Update `docs/DESIGN_SYSTEM.md` §7 and the README structure tree if a new file was added.

No central registry is required — SwiftUI auto-discovers files in the synchronized group.

## 9. The Catalog (`DesignSystemPreview`)

`Preview/DesignSystemPreview.swift` renders **everything**: colors (all scheme-adaptive), icons, typography scale, spacing bars, and all components. It is the screenshot surface for QA.

- Launch = `ContentView` renders `DesignSystemPreview`.
- Xcode Live Preview available: `#Preview("Light")` and `#Preview("Dark")`.
- Keep it in sync with every token/component change.

## 10. Rendering Rules (do / don't)

| Do | Don't |
| --- | --- |
| use `ColorKey` / `Color.*` | hard-code `Color(red:…)` in views |
| use `.appStyle(.bodyMedium)` | set font + tracking + case manually |
| use `ImageKey.*` + `.appIcon` | `Image("Heart")` with magic name |
| use `SpacingKey` | inline `8.0` / `16.0` |
| define a token for a new style | fork a token per screen |
| prefer adaptive tokens over literals | assume light mode only |