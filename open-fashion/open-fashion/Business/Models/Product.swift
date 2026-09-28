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