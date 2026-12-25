# Open Fashion

**[Live demo and case study](https://arroziqi.github.io/open-fashion-e-commerce-ios/)** · [Open the web prototype](https://arroziqi.github.io/open-fashion-e-commerce-ios/prototype/)

[![CI](https://github.com/Arroziqi/open-fashion-e-commerce-ios/actions/workflows/ci.yml/badge.svg)](https://github.com/Arroziqi/open-fashion-e-commerce-ios/actions/workflows/ci.yml)

<p>
  <img src="site/media/home.webp" width="24%" alt="Home screen">
  <img src="site/media/product.webp" width="24%" alt="Product screen">
  <img src="site/media/checkout.webp" width="24%" alt="Checkout screen">
  <img src="site/media/success.webp" width="24%" alt="Receipt screen">
</p>

The live demo is an HTML prototype of this SwiftUI app, plus a screen recording of the real one. Orders and payments are simulated in both.

> **Credit:** This app is a **code implementation only — the design is not mine.** The UI is taken from the free, publicly shared *Open Fashion* Figma community file by **OpenUI** (https://www.openui.design). The interface, logo and icons belong to their original authors. The photos are not from the kit: they are CC0 replacements, listed in [docs/IMAGE_CREDITS.md](docs/IMAGE_CREDITS.md). Full credit to [OpenUI](https://www.openui.design) and the Figma community file.

A SwiftUI e-commerce app built **design-system-first** from that *Open Fashion* Figma UI kit. Every color, font, spacing, radius, and icon is a semantic token; every reusable widget is a self-contained component with a `#Preview`. The business screens (home, catalog, product, cart, checkout, blog, profile, …) sit on top of that system.

- **Design source:** [Open Fashion Figma community file](https://www.figma.com/design/eJf3YTsMaUWavzWW2pHV5p/Open-Fashion?node-id=104-212) (free/public, by OpenUI)
- **Author of this code:** the SwiftUI implementation, tokens, components, data mocks, and app logic are mine.
- **Method:** Assets and values are extracted from Figma and re-exposed as Swift tokens (`ColorKey`, `ImageKey`, `TypographyToken`, `SpacingKey`, `CornerRadiusToken`).
- **Data:** Bundled JSON mirrors a future REST backend; the app swaps providers without touching views (see `docs/BACKEND_API_SPEC.md`).

## Tech Stack

| Layer | Choice |
| --- | --- |
| Language | Swift 5 |
| UI | SwiftUI |
| Architecture | MVVM-lite: `@StateObject`/`ObservableObject` stores + environment navigation |
| Data | `DataProvider` protocol (bundled JSON now, remote later) + DTO → domain mappers |
| Min iOS | 18.0 |
| Xcode project | `objectVersion 77` — filesystem-synchronized group (new files are picked up automatically, no `.pbxproj` edits) |

## Quick Start

1. Open `open-fashion/open-fashion.xcodeproj` in Xcode.
2. Run the `open-fashion` scheme on an iOS simulator.
3. The app opens on **Home**. Tap the hamburger to open the menu drawer; tap the logo to return home; the bag icon shows a live item count.
4. The **Design System Preview** screen (token + component catalog) is still wired as route `.designSystem` — removed from the menu, but reachable from Xcode previews or by temporarily restoring the menu row.

## App Structure

### Navigation

- `AppRouter.swift` defines `AppRoute` (a `Hashable` enum of every destination) and `AppNavigation` (a value with closures injected via the SwiftUI environment key `\.appNavigation`).
- `ContentView.swift` owns a `NavigationStack(path:)`, injects `CartStore`, `CartStore`/`ProfileStore` singletons and `\.appNavigation`, and resolves each `AppRoute` in `destination(for:)`.
- `goHome` pops to root; `openRoute(_:)` pushes any route; specific helpers (`openProduct`, `openPost`, `openCart`, …) cover the common hops.

### Stores (shared singletons)

| Store | Responsibility |
| --- | --- |
| `CartStore` | Cart line items (one line per product, size and color; 99 max), `add/setQuantity/remove/clear`, `count` (badge) & `subtotal` |
| `ProfileStore` | Personal info (`fullName`, `email`, `phone`, `gender`, `avatarData`) + saved `Address`es + preferred payment |
| `FavoritesStore` | Shared favorite/bookmark id set, consistent wherever an id appears |
| `ProductCatalog`, `BlogCatalog`, `NewArrivalCatalog`, `HeroCatalog`, `HomeCollectionCatalog`, … | Load and cache their JSON feeds |

### Models

`Product`, `Post` (with `tag`, `uploadLabel`, `paragraphs`), `Category`, `Collection`, `Address`, `DeliveryOption`, `PaymentMethod`, `CartItem`, `ProductDescription`, `PolicyItem`, etc. DTOs mirror the backend JSON; a `toDomain()` mapper is the only place translation happens.

## Screens

| Screen | Notes |
| --- | --- |
| `HomeView` | Hero banner carousel, trending, new arrival grid (tabs), just-for-you carousel, brand, collections, follow-us |
| `CategoryView` | Grid / Full / List modes, gender filter, pagination (`AppPagination`) |
| `ProductDetailView` | `classic` + `gallery` layouts; image slideshow (`AppCarousel`), color/size row, add-to-basket bar with favorite, description blocks, collapsible policy list, "You may also like" grid + footer |
| `SearchView` | Idle / recent / results |
| `CartView` | Empty + filled states, quantity stepper, per-item delete (X), subtotal, checkout CTA; badge count on the header bag |
| `Checkout` (`App/Features/Checkout/`) | Shopee-style: delivery address (saved vs. add), delivery options with cost, promo code (`OPEN10`), payment method, order summary. Totals come from `CheckoutPricing`; title uses `AppSectionTitle` |
| `PaymentSuccessView` | Receipt with the same totals as checkout, from an `OrderReceipt` snapshot; the cart is cleared |
| `ProfileView` (`App/Features/Profile/`) | Avatar picker (`PhotosPicker`), personal info, saved addresses, Save + toast |
| `BlogListView` | Two view modes (big list + compact detail) with tag filter and a single view-mode toggle |
| `BlogPostView` | Hero image, multi-paragraph body, "Posted by … \| N days ago", hashtags, share row, footer |
| `OurStoryView` | Editorial copy + full-width hero image + newsletter sign-up |
| `ContactView` | Icon → copy → CTA blocks (chat, text, social) |
| `AddAddressView`, `AddCardView` | Address form (saves into `ProfileStore`), card screen with a fixed test card (it never asks for a real one) |

Deleted in later iterations: the standalone Collection landing/detail pages (collection content now lives only in the home page).

## Design System

Everything is token-driven. See [`docs/DESIGN_SYSTEM.md`](docs/DESIGN_SYSTEM.md) for the full catalog and rebranding rules.

- **Colors** — `ColorKey` → semantic names (`primary`, `background`, `surface`, `titleActive`, `bodyText`, `labelText`, `borderLine`, `dividerLine`, `buttonFill`, `buttonText`, …). Light/dark defined in the asset catalog.
- **Typography** — `TypographyToken` (Tenor Sans body/labels/prices, Sora inputs, Bodoni Moda display). `appFont(_:)` applies size, tracking, uppercase, and line spacing in one call. Tokens include `paragraph` (16/20) and `note` (14/22).
- **Spacing & radius** — `SpacingKey` (`xxSmall`…`xxxLarge`, `screenInset`, `cardGap`) and `CornerRadiusToken`.
- **Icons** — `ImageKey` → SVG imagesets rendered as templates, tinted by `appIcon(_:size:tint:)`.
- **Components** (`DesignSystem/Components/`) — `AppButton`, `AppHeader`, `AppFooter`, `AppTag`, `AppTextField`, `AppSearchField`, `AppCarousel` (+ diamond `AppCarouselIndicator`), `AppPagination`, `AppSizeSelector`, `AppQuantityStepper`, `AppRating`, `AppSectionHeader`, `AppSectionTitle`, `AppDivider`, `AppShimmer`, `AppIconButton`, `AppFavoriteButton`, `FlowRow`, `BrandLogo`.
- **Business components** (`Business/Components/`) — `PageLayout`, `ProductCard` (grid / full / list / home / homeLeading / wide), `CartItemRow`, `PostCard` (large / detail), `FitWidthImageView`, `ProductImageView`.

### Conventions

- New tokens go in `DesignSystem/DesignSystem.swift`; components stay self-contained with a `#Preview`.
- Each feature file stays under **200 lines** — big screens are split into a main file plus `extension`s in a subfolder (see `App/Features/ProductDetail/`, `App/Features/Checkout/`, `App/Features/Profile/`).
- Images that must not shift layout reserve a placeholder box via `FitWidthImageView(placeholderRatio:)`.

## Fonts

Registered **at runtime** by `FontLoader` (CoreText `CTFontManagerRegisterFontsForURL`), so no `Info.plist` edit is needed (`GENERATE_INFOPLIST_FILE = YES`).

| Resource | PostScript name (`AppFont`) |
| --- | --- |
| `TenorSans-Regular.ttf` | `TenorSans` |
| `Sora-Regular/Medium/SemiBold/Bold.ttf` | `Sora-Regular/Medium/SemiBold/Bold` |
| `BodoniModa_28pt-Regular/Italic/Bold/BoldItalic.ttf` | `BodoniModa28pt-*` |

All fonts are SIL Open Font License (`Resources/Fonts/*-OFL.txt`).

## Data

`Resources/Data/*.json` mirrors the backend contract in `docs/BACKEND_API_SPEC.md`:

- `products.json` (with `colors`, `descriptions`, `care`, `sizes`), `posts.json` (18 posts, 6 per tag), `categories.json`, `collections.json`, `newArrivals.json`, `homeCollections.json`, `hero.json`, `brands.json`, `trendingTags.json`, `socialTiles.json`, `openFashionFeatures.json`.
- `BundledDataProvider` decodes a `*ResponseDTO` and maps to domain via `toDomain()`. Swap in a `RemoteDataProvider` to hit a real API — no view changes.

All feeds are bundled, including photos (`imageAsset`, `iconAsset`), so the app works offline. Product names, line names and prices are made up.

## Tests

```bash
xcodebuild test -project open-fashion/open-fashion.xcodeproj -scheme open-fashion -destination 'platform=iOS Simulator,name=iPhone 17'
```

The unit tests cover the DTO mappers, `CartStore`, checkout pricing, product search, and whether every bundled feed decodes and every photo it names exists.

## Showcase site

`site/` holds the landing page and the web prototype. It needs Node 20 or later and has no dependencies. The build reads the tokens from `DesignSystem.swift` and the asset catalog, and copies the app's own JSON, photos, icons and fonts, so the site follows the app.

```bash
cd site && npm test && npm run serve   # http://localhost:4173
```

A push to `main` deploys it to GitHub Pages.

## Documentation

- [`docs/DESIGN_SYSTEM.md`](docs/DESIGN_SYSTEM.md) — tokens, components, adding components, rebranding rules, dark mode.
- [`docs/BUSINESS_DESIGN.md`](docs/BUSINESS_DESIGN.md) — features/pages spec, component dependency map, validation checklist.
- [`docs/BACKEND_API_SPEC.md`](docs/BACKEND_API_SPEC.md) — endpoint/field contract the dummy JSON mirrors.
- [`docs/IMAGE_CREDITS.md`](docs/IMAGE_CREDITS.md) — source and license of every photo.

## Iteration Process

1. Export new Figma components/tokens into `Assets.xcassets`.
2. Add matching Swift tokens/components under `DesignSystem/`.
3. Ship a `#Preview` with every component.
4. Update `DesignSystemPreview` so the catalog reflects the change.
5. Update this `README.md` and `docs/DESIGN_SYSTEM.md` in the same change.

## License

- **Design:** Not mine. All designs derive from the public *Open Fashion* Figma community file by **OpenUI** — full credit to them. Respect the original file's license/terms when reusing.
- **Code:** The Swift implementation in this repository is written by me.
- **Photos:** CC0, from StockSnap ([credits](docs/IMAGE_CREDITS.md)).
- **Fonts:** SIL Open Font License.
