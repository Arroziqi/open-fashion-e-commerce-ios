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
    let categoryId: String?
    let description: String?
    let care: [String]?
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
}

struct HeroDTO: Decodable {
    let id: String
    let title: String
    let cta: String
    let imageUrl: String?
    let imageAsset: String?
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
            categoryId: categoryId,
            description: description,
            care: care ?? []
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
        Post(id: id, title: title, date: date, excerpt: excerpt, image: image, body: body ?? "")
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