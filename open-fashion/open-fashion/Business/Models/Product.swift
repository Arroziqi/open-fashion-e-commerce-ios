import Foundation

struct Product: Identifiable, Hashable {
    let id: String
    let brand: String
    let name: String
    let price: Double
    let imageAsset: String
    let images: [String]
    let tag: String?
    let rating: Double?
    let ratingCount: Int?
    let isNew: Bool
    let sizes: [String]
    let categoryId: String?
    let gender: String?
    let description: String?
    let care: [String]

    var primaryImage: String { images.first ?? imageAsset }

    init(
        id: String,
        brand: String,
        name: String,
        price: Double,
        imageAsset: String,
        images: [String] = [],
        tag: String? = nil,
        rating: Double? = nil,
        ratingCount: Int? = nil,
        isNew: Bool = false,
        sizes: [String] = [],
        categoryId: String? = nil,
        gender: String? = nil,
        description: String? = nil,
        care: [String] = []
    ) {
        self.id = id
        self.brand = brand
        self.name = name
        self.price = price
        self.imageAsset = imageAsset
        self.images = images
        self.tag = tag
        self.rating = rating
        self.ratingCount = ratingCount
        self.isNew = isNew
        self.sizes = sizes
        self.categoryId = categoryId
        self.gender = gender
        self.description = description
        self.care = care
    }
}

struct Category: Identifiable, Hashable {
    let id: String
    let title: String
    let image: String
    let productCount: Int
}

struct Collection: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let image: String
    let productIds: [String]
}

struct Post: Identifiable, Hashable {
    let id: String
    let title: String
    let date: String
    let excerpt: String
    let image: String
    let body: String
}

// MARK: - Image source resolution
// A product image source is either a bundled asset name or a remote (http)
// URL (dummy JSON mimics a REST payload, real backend serves the URLs).

extension Product {
    static func remoteImageURL(_ value: String) -> URL? {
        value.hasPrefix("http") ? URL(string: value) : nil
    }

    static func bundledImageAsset(_ value: String) -> String? {
        value.isEmpty || value.hasPrefix("http") ? nil : value
    }

    var imageURL: URL? { Self.remoteImageURL(imageAsset) }
    var imageAssetName: String? { Self.bundledImageAsset(imageAsset) }
}