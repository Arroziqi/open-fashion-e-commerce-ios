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
    let colors: [String]
    let categoryId: String?
    let gender: String?
    let description: String?
    let care: [String]
    let descriptions: [ProductDescription]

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
        colors: [String] = [],
        categoryId: String? = nil,
        gender: String? = nil,
        description: String? = nil,
        care: [String] = [],
        descriptions: [ProductDescription] = []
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
        self.colors = colors
        self.categoryId = categoryId
        self.gender = gender
        self.description = description
        self.care = care
        self.descriptions = descriptions
    }
}

/// A titled description block shown on the product detail page. A product can
/// carry several (e.g. Material / Fit / Care), each with its own body copy.
struct ProductDescription: Identifiable, Hashable {
    let id: String
    let title: String
    let body: String

    init(id: String = UUID().uuidString, title: String, body: String) {
        self.id = id
        self.title = title
        self.body = body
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
    let tag: String?
}

extension Post {
    private static let dateParser: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()

    private static let dateOutput: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yyyy"
        return formatter
    }()

    /// "4 days ago" within the last week, otherwise a `dd/MM/yyyy` date.
    var uploadLabel: String {
        guard let published = Self.dateParser.date(from: date) else { return date }
        let days = Calendar.current.dateComponents([.day], from: published, to: Date()).day ?? 0
        if days < 7 {
            if days <= 0 { return "Today" }
            return days == 1 ? "1 day ago" : "\(days) days ago"
        }
        return Self.dateOutput.string(from: published)
    }

    /// Body split into paragraphs on blank lines.
    var paragraphs: [String] {
        body
            .components(separatedBy: "\n\n")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
    }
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