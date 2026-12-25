import Foundation

// MARK: - API DTOs
// Mirror the future backend responses verbatim. The mapper is the only
// place allowed to translate DTO -> domain, so swapping data sources
// (bundle JSON vs remote API) never touches view code.

struct ProductsResponseDTO: Decodable {
    let products: [ProductDTO]
    let meta: ResponseMetaDTO?
}

struct CategoriesResponseDTO: Decodable {
    let categories: [CategoryDTO]
}

struct CollectionsResponseDTO: Decodable {
    let collections: [CollectionDTO]
}

struct PostsResponseDTO: Decodable {
    let posts: [PostDTO]
}

struct HeroResponseDTO: Decodable {
    let heroes: [HeroDTO]
}

struct BrandsResponseDTO: Decodable {
    let brands: [BrandDTO]
}

struct HomeCollectionsResponseDTO: Decodable {
    let homeCollections: [HomeCollectionDTO]
}

struct TrendingTagsResponseDTO: Decodable {
    let trendingTags: [TrendingTagDTO]
}

struct OpenFashionFeaturesResponseDTO: Decodable {
    let features: [OpenFashionFeatureDTO]
}

struct SocialTilesResponseDTO: Decodable {
    let socialTiles: [SocialTileDTO]
}

struct ResponseMetaDTO: Decodable {
    let count: Int?
}

struct ProductDTO: Decodable {
    let id: String
    let brand: String
    let name: String
    let price: Double
    let currency: String?
    let image: String
    let images: [String]
    let tag: String?
    let rating: Double?
    let ratingCount: Int?
    let isNew: Bool?
    let sizes: [String]
    let colors: [String]?
    let categoryId: String?
    let gender: String?
    let description: String?
    let care: [String]?
    let descriptions: [ProductDescriptionDTO]?
}

struct ProductDescriptionDTO: Decodable {
    let title: String
    let body: String
}

struct CategoryDTO: Decodable {
    let id: String
    let title: String
    let image: String
    let productCount: Int?
}

struct CollectionDTO: Decodable {
    let id: String
    let title: String
    let subtitle: String
    let image: String
    let productIds: [String]?
}

struct PostDTO: Decodable {
    let id: String
    let title: String
    let date: String
    let excerpt: String
    let image: String
    let body: String?
    let tag: String?
}

struct HeroDTO: Decodable {
    let id: String
    let title: String
    let cta: String
    let imageUrl: String?
    let imageAsset: String?
}

struct BrandDTO: Decodable {
    let id: String
    let name: String
    let logoUrl: String?
}

struct HomeCollectionDTO: Decodable {
    let id: String
    let title: String?
    let imageUrl: String?
    let imageAsset: String?
    let order: Int?
    let layout: String?
}

struct TrendingTagDTO: Decodable {
    let id: String
    let label: String
}

struct OpenFashionFeatureDTO: Decodable {
    let id: String
    let iconUrl: String?
    let iconAsset: String?
    let text: String
}

struct SocialTileDTO: Decodable {
    let id: String
    let imageUrl: String?
    let imageAsset: String?
    let username: String
}

// MARK: - Mapper

extension ProductDTO {
    func toDomain() -> Product {
        Product(
            id: id,
            brand: brand,
            name: name,
            price: price,
            imageAsset: image,
            images: images.isEmpty ? [image] : images,
            tag: tag,
            rating: rating,
            ratingCount: ratingCount,
            isNew: isNew ?? false,
            sizes: sizes,
            colors: colors ?? [],
            categoryId: categoryId,
            gender: gender,
            description: description,
            care: care ?? [],
            descriptions: (descriptions ?? []).map {
                ProductDescription(title: $0.title, body: $0.body)
            }
        )
    }
}

extension CategoryDTO {
    func toDomain() -> Category {
        Category(id: id, title: title, image: image, productCount: productCount ?? 0)
    }
}

extension CollectionDTO {
    func toDomain() -> Collection {
        Collection(
            id: id,
            title: title,
            subtitle: subtitle,
            image: image,
            productIds: productIds ?? []
        )
    }
}

extension PostDTO {
    func toDomain() -> Post {
        Post(id: id, title: title, date: date, excerpt: excerpt, image: image, body: body ?? "", tag: tag)
    }
}

extension HeroDTO {
    func toDomain() -> Hero {
        let isRemote = imageUrl?.hasPrefix("http") == true
        return Hero(
            id: id,
            title: title,
            cta: cta,
            imageURL: isRemote ? URL(string: imageUrl ?? "") : nil,
            imageAsset: isRemote ? nil : imageAsset
        )
    }
}

extension BrandDTO {
    func toDomain() -> Brand {
        Brand(
            id: id,
            name: name,
            logoURL: logoUrl.flatMap { $0.hasPrefix("http") ? URL(string: $0) : nil }
        )
    }
}

extension HomeCollectionDTO {
    func toDomain() -> HomeCollection {
        let parsedLayout: HomeCollectionLayout = layout == "padded" ? .padded : .fullBleed
        return HomeCollection(
            id: id,
            title: title ?? "",
            imageURL: imageUrl.flatMap { $0.hasPrefix("http") ? URL(string: $0) : nil },
            imageAsset: imageAsset,
            order: order ?? 0,
            layout: parsedLayout
        )
    }
}

extension TrendingTagDTO {
    func toDomain() -> TrendingTag {
        TrendingTag(id: id, label: label)
    }
}

extension OpenFashionFeatureDTO {
    func toDomain() -> OpenFashionFeature {
        OpenFashionFeature(
            id: id,
            iconURL: iconUrl.flatMap { $0.hasPrefix("http") ? URL(string: $0) : nil },
            iconAsset: iconAsset,
            text: text
        )
    }
}

extension SocialTileDTO {
    func toDomain() -> SocialTile {
        SocialTile(
            id: id,
            imageURL: imageUrl.flatMap { $0.hasPrefix("http") ? URL(string: $0) : nil },
            imageAsset: imageAsset,
            username: username
        )
    }
}