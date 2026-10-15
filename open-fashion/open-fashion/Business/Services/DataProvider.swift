import Foundation

// MARK: - Data provider contract
// The app talks to `DataProviding`. Today it is backed by bundled JSON
// (dummy data). When the backend is ready, swap the concrete provider
// in `ProductCatalog` / future catalog services to `RemoteDataProvider`
// which implements the same endpoints — views stay untouched.

protocol DataProviding {
    func products() async throws -> [Product]
    func newArrivals() async throws -> [Product]
    func categories() async throws -> [Category]
    func collections() async throws -> [Collection]
    func posts() async throws -> [Post]
    func hero() async throws -> [Hero]
    func brands() async throws -> [Brand]
    func homeCollections() async throws -> [HomeCollection]
    func trendingTags() async throws -> [TrendingTag]
    func openFashionFeatures() async throws -> [OpenFashionFeature]
    func socialTiles() async throws -> [SocialTile]
}

// MARK: - Bundled JSON (dummy data)

struct BundledDataProvider: DataProviding {
    /// Resources/*.json flatten to the bundle root in synchronized-group builds.
    static let bundleDirectory: String? = nil

    func products() async throws -> [Product] {
        try Self.decode(ProductsResponseDTO.self, "products").products.map { $0.toDomain() }
    }

    func newArrivals() async throws -> [Product] {
        try Self.decode(ProductsResponseDTO.self, "newArrivals").products.map { $0.toDomain() }
    }

    func categories() async throws -> [Category] {
        try Self.decode(CategoriesResponseDTO.self, "categories").categories.map { $0.toDomain() }
    }

    func collections() async throws -> [Collection] {
        try Self.decode(CollectionsResponseDTO.self, "collections").collections.map { $0.toDomain() }
    }

    func posts() async throws -> [Post] {
        try Self.decode(PostsResponseDTO.self, "posts").posts.map { $0.toDomain() }
    }

    func hero() async throws -> [Hero] {
        try Self.decode(HeroResponseDTO.self, "hero").heroes.map { $0.toDomain() }
    }

    func brands() async throws -> [Brand] {
        try Self.decode(BrandsResponseDTO.self, "brands").brands.map { $0.toDomain() }
    }

    func homeCollections() async throws -> [HomeCollection] {
        try Self.decode(HomeCollectionsResponseDTO.self, "homeCollections").homeCollections.map { $0.toDomain() }
    }

    func trendingTags() async throws -> [TrendingTag] {
        try Self.decode(TrendingTagsResponseDTO.self, "trendingTags").trendingTags.map { $0.toDomain() }
    }

    func openFashionFeatures() async throws -> [OpenFashionFeature] {
        try Self.decode(OpenFashionFeaturesResponseDTO.self, "openFashionFeatures").features.map { $0.toDomain() }
    }

    func socialTiles() async throws -> [SocialTile] {
        try Self.decode(SocialTilesResponseDTO.self, "socialTiles").socialTiles.map { $0.toDomain() }
    }

    static func syncProducts() -> [Product] {
        (try? decode(ProductsResponseDTO.self, "products"))?.products.map { $0.toDomain() } ?? []
    }

    static func syncNewArrivals() -> [Product] {
        (try? decode(ProductsResponseDTO.self, "newArrivals"))?.products.map { $0.toDomain() } ?? []
    }

    static func syncPosts() -> [Post] {
        (try? decode(PostsResponseDTO.self, "posts"))?.posts.map { $0.toDomain() } ?? []
    }

    static func syncCollections() -> [Collection] {
        (try? decode(CollectionsResponseDTO.self, "collections"))?.collections.map { $0.toDomain() } ?? []
    }

    static func syncHeroes() -> [Hero] {
        (try? decode(HeroResponseDTO.self, "hero"))?.heroes.map { $0.toDomain() } ?? []
    }

    static func syncBrands() -> [Brand] {
        (try? decode(BrandsResponseDTO.self, "brands"))?.brands.map { $0.toDomain() } ?? []
    }

    static func syncHomeCollections() -> [HomeCollection] {
        (try? decode(HomeCollectionsResponseDTO.self, "homeCollections"))?.homeCollections.map { $0.toDomain() } ?? []
    }

    static func syncTrendingTags() -> [TrendingTag] {
        (try? decode(TrendingTagsResponseDTO.self, "trendingTags"))?.trendingTags.map { $0.toDomain() } ?? []
    }

    static func syncOpenFashionFeatures() -> [OpenFashionFeature] {
        (try? decode(OpenFashionFeaturesResponseDTO.self, "openFashionFeatures"))?.features.map { $0.toDomain() } ?? []
    }

    static func syncSocialTiles() -> [SocialTile] {
        (try? decode(SocialTilesResponseDTO.self, "socialTiles"))?.socialTiles.map { $0.toDomain() } ?? []
    }

    private static func decode<T: Decodable>(_ type: T.Type, _ name: String) throws -> T {
        guard
            let url = Bundle.main.url(forResource: name, withExtension: "json", subdirectory: bundleDirectory)
        else {
            throw ProviderError.fileNotFound(name)
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(type, from: data)
    }
}

enum ProviderError: LocalizedError {
    case fileNotFound(String)
    case remoteNotConfigured

    var errorDescription: String? {
        switch self {
        case .fileNotFound(let name): return "Data file `\(name).json` not found in bundle."
        case .remoteNotConfigured: return "Remote backend not configured yet."
        }
    }
}

// MARK: - Remote (placeholder — swap point for the real backend)
// Implements the same `DataProviding` contract against `BACKEND_API_SPEC.md`.
// Add the base URL + URLSession calls here once the API ships.

struct RemoteDataProvider: DataProviding {
    func products() async throws -> [Product] { throw ProviderError.remoteNotConfigured }
    func newArrivals() async throws -> [Product] { throw ProviderError.remoteNotConfigured }
    func categories() async throws -> [Category] { throw ProviderError.remoteNotConfigured }
    func collections() async throws -> [Collection] { throw ProviderError.remoteNotConfigured }
    func posts() async throws -> [Post] { throw ProviderError.remoteNotConfigured }
    func hero() async throws -> [Hero] { throw ProviderError.remoteNotConfigured }
    func brands() async throws -> [Brand] { throw ProviderError.remoteNotConfigured }
    func homeCollections() async throws -> [HomeCollection] { throw ProviderError.remoteNotConfigured }
    func trendingTags() async throws -> [TrendingTag] { throw ProviderError.remoteNotConfigured }
    func openFashionFeatures() async throws -> [OpenFashionFeature] { throw ProviderError.remoteNotConfigured }
    func socialTiles() async throws -> [SocialTile] { throw ProviderError.remoteNotConfigured }
}