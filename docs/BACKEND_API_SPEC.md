# Backend API Spec — Open Fashion

> The **contract** between app and backend. The iOS app already consumes this shape via bundled JSON dummy data (`Resources/Data/*.json`). When the backend ships, implement these endpoints and swap `BundledDataProvider` → `RemoteDataProvider` in `Business/Services/DataProvider.swift`. No view code changes.

## 1. Conventions

- Base URL: `<BACKEND_BASE_URL>/v1` (placeholder — set in `RemoteDataProvider`).
- Content-Type: `application/json`.
- All responses: `{ "data": … }` style envelope is NOT used — collection keys are explicit (`products`, `categories`, …) as defined below.
- Errors: HTTP status + JSON `{ "error": { "code": "…", "message": "…" } }`.
- Authorization: `Authorization: Bearer <token>` (once auth exists).
- Locale/currency: prices are numeric + `currency` per item (ISO 4217). The app currently renders USD.

## 2. Endpoints

| Method | Path | Response |
| --- | --- | --- |
| GET | `/v1/products` | `ProductsResponseDTO` |
| GET | `/v1/products/{id}` | single product (future) |
| GET | `/v1/categories` | `CategoriesResponseDTO` |
| GET | `/v1/collections` | `CollectionsResponseDTO` |
| GET | `/v1/posts` | `PostsResponseDTO` |
| GET | `/v1/brands` | `BrandsResponseDTO` |
| GET | `/v1/home-collections` | `HomeCollectionsResponseDTO` |
| GET | `/v1/trending-tags` | `TrendingTagsResponseDTO` |
| GET | `/v1/open-fashion-features` | `OpenFashionFeaturesResponseDTO` |
| GET | `/v1/social-tiles` | `SocialTilesResponseDTO` |

Future (cart/checkout/auth) will be added per iteration — update this file alongside.

## 3. GET /v1/products

Query params (to be confirmed with backend): `categoryId`, `tag`, `q` (search), `page`, `limit`, `sort`.

### Response shape

```json
{
  "meta": { "count": 6 },
  "products": [
    {
      "id": "cardigan-angora",
      "brand": "lamerei",
      "name": "Reversible angora cardigan",
      "price": 120.0,
      "currency": "USD",
      "image": "knitRust",
      "images": ["knitRust", "knitCream", "jacketShearling"],
      "tag": "21WN",
      "rating": 4.8,
      "ratingCount": 128,
      "isNew": true,
      "sizes": ["S", "M", "L"],
      "categoryId": "cardigans",
      "description": "…",
      "care": ["Do Not Bleach", "Do Not Tumble Dry", "Iron Low Temperature"]
    }
  ]
}
```

### Field reference

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `id` | string | ✅ | stable identifier |
| `brand` | string | ✅ | shown in Sub-Title / title |
| `name` | string | ✅ | shown body / label |
| `price` | number | ✅ | unit price |
| `currency` | string | ⬜ | ISO 4217; default `USD` |
| `image` | string | ✅ | primary image asset/URL |
| `images` | array<string> | ⬜ | gallery; falls back to `[image]` |
| `tag` | string \| null | ⬜ | e.g. `21WN` |
| `rating` | number \| null | ⬜ | 0–5 |
| `ratingCount` | number \| null | ⬜ | |
| `isNew` | boolean | ⬜ | drives “New Arrival” |
| `sizes` | array<string> | ✅ | |
| `categoryId` | string \| null | ⬜ | |
| `description` | string \| null | ⬜ | |
| `care` | array<string> | ⬜ | care-label icons map (`ImageKey`) |

> `image`/`images` will become URLs in prod. The app resolves them to `Image(product.imageAsset)`; the mapper may later map URL → remote image loader. That change is confined to the `ProductDTO.toDomain()` mapper.

## 4. GET /v1/categories

```json
{
  "categories": [
    { "id": "cardigans", "title": "Cardigans", "image": "knitRust", "productCount": 3 }
  ]
}
```

## 5. GET /v1/collections

```json
{
  "collections": [
    {
      "id": "new-collection",
      "title": "New Collection",
      "subtitle": "Soft knits for the in-between season",
      "image": "jacketShearling",
      "productIds": ["cardigan-angora", "knit-cropped", "boucle-nude"]
    }
  ]
}
```

## 6. GET /v1/posts

```json
{
  "posts": [
    {
      "id": "post-cape-town",
      "title": "The Cozy Edit: Knitwear to Live In",
      "date": "2026-09-12",
      "excerpt": "…",
      "image": "knitRust",
      "body": "…"
    }
  ]
}
```

## 7. GET /v1/brands

Home brand logo strip (HomeBrandSection). Order = display order.

```json
{
  "brands": [
    {
      "id": "atelier",
      "name": "Atelier",
      "logoUrl": "https://cdn.example.com/brands/atelier.png"
    }
  ]
}
```

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `id` | string | ✅ | stable identifier |
| `name` | string | ✅ | accessibility label |
| `logoUrl` | string \| null | ⬜ | absolute http(s) URL; non-http values map to `nil` |

## 8. GET /v1/home-collections

Home Collections section (HomeCollectionSection). Returned sorted by `order`; the app re-sorts defensively.

```json
{
  "homeCollections": [
    {
      "id": "oct-collection",
      "title": "New Collection",
      "imageUrl": "https://cdn.example.com/10-oct-collection.png",
      "order": 1,
      "layout": "full"
    },
    {
      "id": "autumn-collection",
      "title": "AUTUMN Collection",
      "imageUrl": "https://cdn.example.com/autumn-collection.png",
      "order": 2,
      "layout": "padded"
    }
  ]
}
```

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `id` | string | ✅ | stable identifier |
| `title` | string \| null | ⬜ | accessibility label |
| `imageUrl` | string \| null | ⬜ | absolute http(s) URL; non-http values map to `nil` |
| `imageAsset` | string \| null | ⬜ | bundled image name, used when there is no `imageUrl` |
| `order` | number \| null | ⬜ | 1-indexed display order; default `0` |
| `layout` | string \| null | ⬜ | `full` → full-bleed (edge to edge); `padded` → 40pt horizontal inset; anything else = `full` |

## 9. GET /v1/trending-tags

@Trending tag pills (HomeTrendingSection). The app renders each label with a leading `#` (`#\(label)`), so the payload stores the bare label. Style is fixed by the design system: pill fill `GrayscaleInputBg`, text `GrayscaleBody`, no stroke, width hugs content.

```json
{
  "trendingTags": [
    { "id": "dress", "label": "Dress" },
    { "id": "cardigan", "label": "Cardigan" }
  ]
}
```

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `id` | string | ✅ | stable identifier |
| `label` | string | ✅ | bare label; app prefixes `#` when rendering |

## 10. GET /v1/open-fashion-features

Home Open Fashion section (HomeOpenFashionSection). 2x2 feature grid.

```json
{
  "features": [
    {
      "id": "feature-1",
      "iconUrl": "https://cdn.example.com/Miroodles_Sticker.png",
      "text": "#2021"
    }
  ]
}
```

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `id` | string | ✅ | stable identifier |
| `iconUrl` | string \| null | ⬜ | absolute http(s) URL; non-http values map to `nil` |
| `iconAsset` | string \| null | ⬜ | bundled `ImageKey` name, used when there is no `iconUrl` |
| `text` | string | ✅ | feature label |

## 11. GET /v1/social-tiles

Home Follow Us grid (HomeFollowUsSection). Order = grid order (row-major, 2 columns).

```json
{
  "socialTiles": [
    {
      "id": "tile-1",
      "imageUrl": "https://cdn.example.com/Rectangle_335.png",
      "username": "@miya"
    }
  ]
}
```

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `id` | string | ✅ | stable identifier |
| `imageUrl` | string \| null | ⬜ | absolute http(s) URL; non-http values map to `nil` |
| `imageAsset` | string \| null | ⬜ | bundled image name, used when there is no `imageUrl` |
| `username` | string | ✅ | rendered in the gradient bar (includes `@`) |

## 12. Swapping the Data Source (app side)

| Concern | Bundled JSON (now) | Remote (future) |
| --- | --- | --- |
| Provider | `BundledDataProvider` | `RemoteDataProvider` |
| Files | `Resources/Data/*.json` | `GET /v1/*` |
| Load | sync decode at `ProductCatalog.init` | async refetch + loading/error states |
| Mapping | `DTO→domain` (unchanged) | `DTO→domain` (unchanged) |

The mapper in `Business/Services/DataModels.swift` is the single point of translation. Keep `RemoteDataProvider` conforming to `DataProviding` so views stay isolated.

## 13. Versioning / iteration rule

- Adding a field? Add to DTO + JSON + this spec in the same change.
- Adding an endpoint? Add a new `*.json`, a `DataProviding` requirement, its DTO, and this spec page — same PR.
- Never change a contract field without updating this file; the dummy JSON is the **living example** the backend can reference.