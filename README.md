# Open Fashion — Design System Starter

A **design-system-first SwiftUI template** derived from the *Open Fashion* Figma UI kit. The goal is a **feature-agnostic, business-agnostic** starter that can be reused and rebranded across projects without redefining token names, component APIs, or asset keys.

## Overview

- **What it is:** A working SwiftUI app whose UI is driven entirely by design tokens and reusable components. No business logic, no domain models, no screens beyond the token catalog.
- **Origin:** Figma file — [Open Fashion](https://www.figma.com/design/eJf3YTsMaUWavzWW2pHV5p/Open-Fashion?node-id=104-212)
- **Method:** Assets and codes extracted directly from the Figma `Component` page (colors, icons, buttons, tags, header, footer, typography, spacing), then re-exposed as semantic Swift tokens.
- **Design system:** Everything lives in 4 token categories — `ColorKey`, `ImageKey`, `TypographyToken`, `SpacingKey` — plus reusable SwiftUI components under `DesignSystem/Components/`.
- **Dark mode:** Figma only defines light values; the dark palette is self-defined in the asset catalog (`appearances: luminosity dark`). See `docs/DESIGN_SYSTEM.md` for the exact mapping.

## Tech Stack

| Layer | Choice |
| --- | --- |
| Language | Swift 5 |
| UI | SwiftUI |
| Framework state | None (feature-agnostic) |
| Data | None / SwiftData removed on purpose |
| Minimum iOS | 26.2 (adjustable in project settings) |
| Xcode project | `objectVersion 77` — filesystem-synchronized group (no manual project edits needed) |

## Quick Start

1. Open `open-fashion/open-fashion.xcodeproj` in Xcode.
2. Run the `open-fashion` scheme on an iOS simulator.
3. First launch opens the **Home** screen (sample catalog from bundled JSON). Open **Design System Preview** via the menu drawer → “Design System”, or use the Xcode `#Preview`s.

## Repository Layout

```
open-fashion/
├── App/                          # App entry + navigation + feature screens
│   ├── open_fashionApp.swift     # Font registration on launch
│   ├── ContentView.swift         # NavigationStack router (AppRoute)
│   ├── AppRouter.swift          # Route enum + navigation environment
│   ├── MenuDrawer.swift          # Slide-in menu (Figma Menu)
│   └── Features/                # Business screens
│       ├── HomeView.swift          # Home (trending/products/collection)
│       ├── CategoryView.swift      # Grid/Full/List modes + filter + pagination
│       ├── ProductDetailView.swift # L1 + L2 (gallery) layouts, add-to-basket, related
│       ├── SearchView.swift        # idle / recent / results
│       ├── CartView.swift          # empty + filled states
│       ├── CheckoutView.swift      # canonical checkout
│       ├── PaymentSuccessView.swift
│       ├── Blog/                   # BlogListView (list/grid + load more), BlogPostView
│       ├── Forms/                  # OurStoryView, ContactView, AddAddressView, AddCardView (2-state)
│       ├── Collection/             # CollectionLandingView + CollectionDetailView
│       ├── MenuView.swift          # legacy push menu (drawer preferred)
│       ├── StubFeatureView.swift   # placeholder for non-core features
│       └── NotFoundView.swift      # 404
├── Business/                     # Business layer
│   ├── Models/                   # Product, Category, Collection, Post, CartStore
│   ├── Services/                 # DataProvider (bundled/remote), DTO mapper, ProductCatalog, BlogCatalog, CollectionCatalog
│   └── Components/               # ProductCard (4 modes), CartItemRow, PostCard, PageLayout
├── DesignSystem/
│   ├── DesignSystem.swift        # Core tokens: ColorKey, ImageKey, TypographyToken, SpacingKey, CornerRadiusToken
│   ├── FontLoader.swift          # Registers bundled TTF fonts at launch
│   ├── Modifiers.swift           # appCard() / appDivider() helpers
│   └── Components/               # Reusable UI components (each self-contained + previewed)
│       ├── AppButton.swift
│       ├── AppHeader.swift
│       ├── AppFooter.swift
│       ├── AppTag.swift
│       ├── AppTextField.swift
│       ├── AppSearchField.swift
│       ├── AppPagination.swift
│       ├── AppSizeSelector.swift
│       ├── AppQuantityStepper.swift
│       ├── AppRating.swift
│       ├── AppSectionHeader.swift
│       └── BrandLogo.swift
├── Preview/
│   └── DesignSystemPreview.swift # Token & component catalog screen
├── Assets.xcassets/
│   ├── Colors/                   # 15 semantic color sets (+ AccentColor)
│   ├── Icons/                    # 30 vector icons (SVG, template-rendered)
│   ├── Images/                   # 4 sample product photos (placeholder content)
│   ├── Logo.imageset             # Brand wordmark
│   └── AppIcon.appiconset        # 1024px icon generated from the logo
└── Resources/
    ├── Fonts/                    # 9 TTFs + OFL licenses
    │   # TenorSans-Regular, Sora-Regular/Medium/SemiBold/Bold,
    │   # BodoniModa28pt-Regular/Italic/Bold/BoldItalic
    └── Data/                     # Backend-mirrored dummy JSON
        # products.json, categories.json, collections.json, posts.json
```

## Fonts

Registered **at runtime** via `FontLoader` (CoreText `CTFontManagerRegisterFontsForURL`) — no `Info.plist` edit needed because the app uses `GENERATE_INFOPLIST_FILE = YES`.

PostScript names used in code (`AppFont`):

| Resource | PostScript name |
| --- | --- |
| `TenorSans-Regular.ttf` | `TenorSans` |
| `Sora-Regular.ttf` | `Sora-Regular` |
| `Sora-Medium.ttf` | `Sora-Medium` |
| `Sora-SemiBold.ttf` | `Sora-SemiBold` |
| `Sora-Bold.ttf` | `Sora-Bold` |
| `BodoniModa_28pt-Regular.ttf` | `BodoniModa28pt-Regular` |
| `BodoniModa_28pt-Italic.ttf` | `BodoniModa28pt-Italic` |
| `BodoniModa_28pt-Bold.ttf` | `BodoniModa28pt-Bold` |
| `BodoniModa_28pt-BoldItalic.ttf` | `BodoniModa28pt-BoldItalic` |

All fonts are under the SIL Open Font License (`Resources/Fonts/*-OFL.txt`).

## Documentation

- **Design System** — [`docs/DESIGN_SYSTEM.md`](docs/DESIGN_SYSTEM.md): tokens, components, usage, adding new components, and rebranding rules.
- **Business Design Map** — [`docs/BUSINESS_DESIGN.md`](docs/BUSINESS_DESIGN.md): all 16 features / 29 pages with specs, component dependency map, and the AI-agent validation checklist for the business layer.
- **Backend API Spec** — [`docs/BACKEND_API_SPEC.md`](docs/BACKEND_API_SPEC.md): endpoint/field contract the dummy JSON mirrors; backend implements this, app swaps provider.

## Iteration Process

This repository is treated as a living template. Each iteration:

1. New Figma component / token is exported into `Assets.xcassets`.
2. A new or updated Swift token/component is added under `DesignSystem/`.
3. Every component ships with a `#Preview`.
4. `DesignSystemPreview` is updated so the catalog reflects the change.
5. This `README.md` and `docs/DESIGN_SYSTEM.md` are updated in the same PR.

> The product/business layer (e.g. product cards, cart flows, store data) intentionally stays **out** of this template — see `docs/DESIGN_SYSTEM.md` for the boundary.
```