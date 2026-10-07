# Business Design Map — Open Fashion

> Source of truth for the **business layer** (product, cart, checkout, blog…).
> This is the *spec* that feature implementations and AI agents must validate against.
> Source: Figma page **Open Fashion Screen** (`417:615`).
> Update this file on every design iteration — same discipline as `DESIGN_SYSTEM.md`.

Figma link pattern (replace `:` with `-` in node id):
`https://www.figma.com/design/eJf3YTsMaUWavzWW2pHV5p/Open-Fashion?node-id=<PAGE_ID>`
e.g. Product Detail `678:1162` → `?node-id=678-1162`.

---

## 1. Feature Index

| # | Feature | Pages | Figma refs |
| --- | --- | --- | --- |
| 1 | Home | Home page | `418:616` |
| 2 | Menu | Menu, Menu_Expand | `658:721`, `861:2366` |
| 3 | Cart | Cart_Empty, Cart | `700:1372`, `843:2264` |
| 4 | Search | Search, Search_recent, Search view | `660:812`, `823:2054`, `832:1902` |
| 5 | Video | Full screen | `826:1836` |
| 6 | Category | Category_Grid view, Category_Grid view_Full, Category_Listview | `669:724`, `822:1720`, `671:1121` |
| 7 | Product Detail | Product Detail, Product Detail_Layout2 | `678:1162`, `695:1265` |
| 8 | Blog | Blog_List view, Blog_Grid view, Blog post | `740:1470`, `746:1759`, `746:1904` |
| 9 | Collection | Collection, Collection_Detail | `826:1921`, `840:2176` |
| 10 | Checkout | Checkout (×3) | `728:1889`, `835:3066`, `839:3280` |
| 11 | Payment | Payment success | `802:1677` |
| 12 | Our Story | Our Story | `844:2317` |
| 13 | Contact | Contact us | `845:2413` |
| 14 | Address | Add New Address | `837:3163` |
| 15 | Card | Add New Card, Add New Card (Enter Name State) | `728:2098`, `839:3395` |
| 16 | 404 | 404 | `751:1634` |

**Totals: 16 features, 29 pages.**

---

## 2. Page Specifications

### 2.1 Home — `418:616`

**Sections (top→bottom):** Follow Us (social) → Openfashion (brand intro) → Trending (product tabs) → Product → Video → Collection → Banner/New Arrival → Brand strip (`849:2397`) → Footer.

**Brand strip (`849:2397`, 375×180):** sits after New Arrival with a hairline divider above; no divider between it and Collections. Figma exports it as a single vector — logos pending asset export.

**Components used:** Product card Homepage variant (`431:913`), Tag fill (`549:856`), Button secondary right (`848:2369`), Follow Us social (`852:2405`), Footer (`673:1135`), Product (`430:761`).

**Notes:** Mood/editorial page — image-heavy hero, product entries small (165×200 image zone).

---

### 2.2 Menu — `658:721` & `861:2366`

**State A `658:721`:** collapsed drawer — nav links list, Dropdown block, "Store locator", "Customer service" rows, divider lines, search/avatar top.
**State B `861:2366`:** expanded — extra dropdown/expansion rows for a category.

**Components:** none reusable (raw rows + dividers, no Footer). Pattern = **drawer overlay** (slide-in from left edge per Header `onMenu` callback).

---

### 2.3 Cart — `700:1372` (Empty) & `843:2264` (Filled)

- **Empty:** icon/text placeholder + CTA Button (primary).
- **Filled:** title, list of **Cart item rows** (`700:1478`), divider, subtotal, continue Button.
- **Cart item row structure:** product thumb (100×134) | brand (`Sub-Title 14`), name (`Body-S`), **quantity stepper** (circles +/−, count), price (`Price` token) | **delete**.
- Qty stepper circles: stroke `#C4C4C4` @ 20%, plus icon 16px, count Tenor Sans 14.

---

### 2.4 Search — `660:812`, `823:2054`, `832:1902`

- `660:812` **idle** — search field + hint text.
- `823:2054` **recent** — recent-search tag chips (`Frame 35`, pill) + row of recents.
- `832:1902` **with results** — Searchbox (underline + clear pill + search icon), Filter bar (Border tags `673:1079`), Product grid (`671:966`), Pagination (`673:1229`), Footer.

**Interactions:** type → recents, tap tag → filter query, "Clear" resets.

---

### 2.5 Video — `826:1836`

**Full screen:** cover image + dim layer overlay + central/vcr-style controls (image 15/16, control chrome `833:2105`). No Header/Footer.

---

### 2.6 Category (Product browsing) — `669:724`, `822:1720`, `671:1121`

Three **view-mode variants**, same data:

| Mode | Page | Product variant | Notes |
| --- | --- | --- | --- |
| Grid | `669:724` | Gridview `671:966` | 2-col grid, filter top, Footer |
| Grid full | `822:1720` | Full `823:1922` (image + title + price, no meta) | larger cards |
| List | `671:1121` | Listview `673:858` (thumb + brand/name + rating + size pills `671:1218`) | 1-col rows |

**Shared:** Filter bar (`673:1079` Border tags), Pagination (`673:1229`), Footer. Category title row.

**Interaction:** grid/list toggle icons `GridView`/`ListView` switch mode.

---

### 2.7 Product Detail — `678:1162` & `695:1265`

Layout 1 (`678:1162`):
- Image gallery (`854:2422`) → Product variation (size `Group 199` pills, `854:2425`) → "You also may like" section (Gridview cards) → Burger CTA (`861:2986`, Add to basket) → Footer.

Layout 2 (`695:1265`):
- Image gallery w/ thumbnails (`856:2441`) → Product variaty incl size (`696:1471` Group) → Gallery strip → Service block (COD/Return/CARE rows + **Truck** `865:2322` + icons) → Related product carousel (Gridview) → CTA → Footer.

**Content blocks:** price `$…` (Price token), brand Sub-Title, name Body, rating row, size pills (selected state), qty stepper, CTA, delivery/shipping info rows.

---

### 2.8 Blog — `740:1470`, `746:1759`, `746:1904`

- **List `740:1470`:** Title, Tag chip, posts vertical (**Post** `742:1567`: image + date + title + excerpt), "Load more" Button secondary, Footer.
- **Grid `746:1759`:** same but **Post grid** (`746:1856`, image cards), Button secondary.
- **Detail `746:1904`:** hero image, title, meta, paragraph, image, paragraph, share GROUP.

---

### 2.9 Collection — `826:1921` & `840:2176`

- **Landing `826:1921`:** multiple editorial collection blocks (`856:2504/5/6` — image + title + CTA), Footer.
- **Detail `840:2176`:** collection hero + "You May Also Like" grid (Gridview cards) + Footer.

---

### 2.10 Checkout — `728:1889`, `835:3066`, `839:3280`

Three checkout compositions (choose canonical at implementation):

- `728:1889` — step-summary rows (address/payment/delivery lines), Cart item, totals lines, CTA.
- `835:3066` — address blocks (two FRAMEs), Cart (`700:1478`), subtotal/CTA.
- `839:3280` — contact/delivery/payment GROUP blocks (radio-like rows), CTA.

**Shared skeleton:** shipping/payment summary + Cart item + total + **Continue/Pay Button (primary, large, leading bag icon)** + return-to-cart link.

---

### 2.11 Payment — `802:1677`

**Payment success:** checkmark, amount + order info block, dashed "receipt" GROUP (`806:2275`), Cart item row, **Primary Button** (continue) + **Secondary Button** (back home `861:3052`), dividers.

---

### 2.12 Our Story — `844:2317`

Image + editorial paragraphs + title + **Input/Text/Light** (`845:2394`) + subscribe Button (`861:3078`, primary L).

---

### 2.13 Contact — `845:2413`

Title, 3 contact GROUP blocks (call / email / address rows, each with Button `861:3085`), Footer.

---

### 2.14 Add New Address — `837:3163`

Form fields (name, phone, city…, `Input/Text/Light` underline inputs ×3+), GROUP rows (e.g. save-as type), CTA **Save** (`861:3013`).

---

### 2.15 Card — `728:2098` & `839:3395`

- **`728:2098`** normal: 5 underline inputs (card number, expiry, CVV…), card-art placeholder.
- **`839:3395`** "Enter Name" state: same + extra prompt field `839:3479`.

**Validation-heavy screen** (card format, expiry, security).

---

### 2.16 404 — `751:1634`

Big title, subtitle, primary Button (back home, small `848:2375`), Footer.

---

## 3. Component Dependency Map

Legend: ✅ = already in `DesignSystem/`, 🧱 = to build in business layer.

### Presentational (DS level)
| Figma component | Swift view | Status |
| --- | --- | --- |
| Button set `861:3107` | `AppButton` | ✅ |
| Tag set `862:2439` | `AppTag` | ✅ |
| Header `658:708` | `AppHeader` | ✅ |
| Footer `673:1135` | `AppFooter` | ✅ |
| Logo `651:927` | `BrandLogo` | ✅ |
| Group 199 / size pill `671:1218` | `AppSizeSelector` | ✅ |
| Qty stepper (Cart) | `AppQuantityStepper` | ✅ |
| Page number `673:1229` | `AppPagination` | ✅ |
| Rating star row | `AppRating` | ✅ |
| Input/Text/Light `845:2394` | `AppTextField` | ✅ |
| Searchbox `856:2512` | `AppSearchField` | ✅ |
| Truck `865:2322` | `ImageKey.truck` | ✅ |

### Feature-level (business layer — build later)
| Figma component | Needed for | Notes |
| --- | --- | --- |
| Product set `862:2438` (Gridview/Full/Listview/Homepage) | Home, Category, Search, Product Detail | 4 display variants, image + meta |
| Cart item row `700:1478` | Cart, Checkout, Payment | thumb + brand/name + stepper + price |
| Post `742:1567` / `746:1856` | Blog list/grid | image + date + title + excerpt |
| Frame 35 latest-search chip `823:2081` | Search recents | pill w/ label (≈ `AppTag` + delete) |
| Frame 46 social `852:2405` | Home | social icons row |
| Editorial collection block `856:2504/5/6` | Collection | image + title + CTA overlay |
| Service rows (COD/Return/CARE) | Product Detail L2 | icon + label rows + chevron |

---

## 4. Cross-Screen Reuse Rules

1. **All 29 pages share the design language** in §2 — never create per-page styles.
2. **Products everywhere, 4 variants.** A `ProductCard` view must expose `mode` (`.grid/.full/.list/.home`) — same source of data, different layout. Reused in Home, Category (3), Search, Collection, Product Detail.
3. **Pagination** on every list page (Category ×3, Search view) — same `AppPagination`.
4. **Footer** on almost every content page — include via a `PageLayout` wrapper (Header + content + Footer).
5. **CTA Button patterns:** primary-large leads with `.shoppingBag` (`.both` icon variant in `AppButton`), secondary small = back/ghost.
6. Empty/error states: **Cart_Empty** (`700:1372`) and **404** (`751:1634`) define the empty/error pattern for the app.

---

## 5. AI Agent Validation Checklist

Use this to **accept/reject** any business-layer implementation. Each check must pass.

### 5.1 Structural
- [ ] Screen exists in Feature Index (§1) with matching page id; changed/added screens are documented here.
- [ ] Every page has the correct **chrome**: Header/Footer per spec (content pages = Footer; checkout flows = Header only per Figma).
- [ ] Sections appear in the **top→bottom order** given in §2.
- [ ] All reused DS components are the `DesignSystem/*` ones, not re-implementations.

### 5.2 Figma fidelity
- [ ] Product card variant matches the exact Figma variant layout (Grid = 165px thumb + name + price only; List = + rating + size pills; Full = title on image; Home = centered meta).
- [ ] Qty stepper: circle stroke `placeholderText` @25%, count centered, min/max honored.
- [ ] Pagination active cell = `bodyText` bg + `surfaceBright` text; inactive = `placeholderText` @10%.
- [ ] Size pills selected = solid `primary` fill; unselected = `borderLine` outline.
- [ ] Underline inputs: 1px line, `primary` when focused, placeholder token otherwise.
- [ ] CTA placement/types match per page (primary-large for submit/pay, secondary for back).

### 5.3 Token discipline
- [ ] Zero hard-coded hex/rgb anywhere — only `Color.*`/`ColorKey`.
- [ ] Zero inline font sizes/weights — `TypographyToken` / `.appStyle`.
- [ ] Zero magic spacing — `SpacingKey`.
- [ ] All new assets registered: added to `ImageKey`, icon count + table in `DESIGN_SYSTEM.md` updated.
- [ ] Icons used via `.renderingMode(.template)` + `appIcon` tints — no baked colors.

### 5.4 Business rules (currently: design-implied only)
- [ ] Cart item: brand → name → stepper → price layout; quantity bounded.
- [ ] Product Detail: size selection required before CTA enabled (design implies).
- [ ] Add New Card screens: field states (normal vs "Enter Name") implemented as a **single screen with state**, not duplicated screens.
- [ ] Checkout: pick ONE canonical layout from §2.10 and reuse across shipping/payment steps.

### 5.5 Quality gates
- [ ] `xcodebuild … build` succeeds.
- [ ] Every business component has a `#Preview` of **all states** (empty/filled/selected/error where applicable).
- [ ] `DesignSystemPreview` still compiles; new DS components registered there.
- [ ] Dark mode mentally checked: contrast passes for new components (swap to dark via preview).
- [ ] This doc updated (page spec / component map / checklist) in the same change.

---

## 6. Suggested Business Build Order

1. `PageLayout` (Header + content + Footer wrapper) + Navigation scaffold (16 features map). ✅
2. `Product` model + `ProductCard` (4 modes) → enables Home, Category (3/3), Search view. ✅
3. `CartItemRow` + Cart (empty/filled) → Checkout + Payment. ✅
4. Blog (`Post` list/grid/detail). ⏳
5. Form screens: Our Story subscribe, Contact, Add New Address, Add New Card (state ×1). ✅
6. 404 + Menu drawer + Video full screen (last, lowest priority). ⏳ (404 + menu route done; drawer overlay + video pending)

---

## 7. Implementation Status (Phase: Business Core Flow)

Updated on the phase-1 iteration.

| Feature | Status | Swift source |
| --- | --- | --- |
| Navigation scaffold | ✅ | `App/ContentView.swift`, `App/AppRouter.swift` |
| PageLayout wrapper | ✅ | `Business/Components/PageLayout.swift` |
| Home | ✅ | `App/Features/HomeView.swift` |
| Menu | ✅ (list scaffold; drawer overlay pending) | `App/Features/MenuView.swift` |
| Search | ✅ (idle / recent / results) | `App/Features/SearchView.swift` |
| Category (+ 3 view modes + pagination + filter) | ✅ | `App/Features/CategoryView.swift` |
| Product Detail (L1: size, qty, add-to-basket, related) | ✅ | `App/Features/ProductDetailView.swift` |
| Cart (empty/filled) | ✅ | `App/Features/CartView.swift` |
| Checkout (canonical `728:1889`) | ✅ | `App/Features/CheckoutView.swift` |
| Payment success | ✅ | `App/Features/PaymentSuccessView.swift` |
| Product model + samples | ✅ | `Business/Models/Product.swift` |
| CartStore (quantity bounded, subtotal) | ✅ | `Business/Models/CartStore.swift` |
| ProductCard (grid/full/list/home) | ✅ | `Business/Components/ProductCard.swift` |
| CartItemRow (+ stepper) | ✅ | `Business/Components/CartItemRow.swift` |
| Blog (list/grid/post) | ✅ | `App/Features/Blog/` + `PostCard` (list/grid), `BlogCatalog` |
| Collection (landing/detail) | ✅ | `App/Features/Collection/` (landing editorial blocks + detail hero/YouMayAlsoLike) |
| Our Story / Contact / Address / Card forms | ✅ | `App/Features/Forms/` (AddCard = 1 screen, 2 state) |
| 404 | ✅ | `NotFoundView` |
| Video full screen | ⏳ stub | `StubFeatureView` |
| Design System catalog (from Menu) | ✅ | `AppRoute.designSystem` → `DesignSystemPreview` |

**Phase 1 sample products:** 4 photo assets exported from Figma fills (`Assets.xcassets/Images/productCardigan/productMohan/productBoucle/productHome`) + 6 `ProductSamples`. These are **placeholder content** — replace with real catalog data later.

**Known deviations to revisit:** *(resolved in iteration 2)*
- ~~Menu is a pushed list~~ → **slide-in drawer** (`App/MenuDrawer.swift`), dimmed backdrop, closes on outside tap.
- Product Detail L2 (`695:1265`) → **implemented** as `DetailLayout.gallery` (thumbnail strip + service/care rows + related) under `App/Features/ProductDetailView.swift`; reachable via `AppRoute.productDetailGallery`.
- Checkout uses layout `728:1889` as canonical (§2.10).
- System nav bar hidden globally; back gesture via custom button (swipe-back works).

---

## 8. Data / Service Layer (iteration 2)

Dummy data now lives in **JSON** (`Resources/Data/*.json`) and is consumed through a provider + mapper so the backend can be swapped in without touching views.

| Layer | File |
| --- | --- |
| Contract | `Business/Services/DataProvider.swift` — `DataProviding` protocol; `BundledDataProvider` (JSON now) vs `RemoteDataProvider` (stub, backend later) |
| DTO + mapper | `Business/Services/DataModels.swift` — decodes API shape, `toDomain()` maps |
| Screen-facing catalog | `Business/Services/ProductCatalog.swift` — `ProductCatalog.shared` (sync-loads JSON; async `refetch()` ready) |
| Dummy data | `Resources/Data/{products,categories,collections,posts}.json` |

> **Backend spec:** `docs/BACKEND_API_SPEC.md` documents the exact endpoints/fields the dummy JSON mirrors. Backend team should implement those; app side only swaps the provider.