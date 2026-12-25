import UIKit
import XCTest
@testable import open_fashion

/// The app ships its own data, so a typo in a JSON file is a bug users would see.
@MainActor
final class BundledDataTests: XCTestCase {
    private let provider = BundledDataProvider()

    func testEveryFeedDecodes() async throws {
        let counts = [
            try await provider.products().count,
            try await provider.newArrivals().count,
            try await provider.categories().count,
            try await provider.collections().count,
            try await provider.posts().count,
            try await provider.hero().count,
            try await provider.brands().count,
            try await provider.homeCollections().count,
            try await provider.trendingTags().count,
            try await provider.openFashionFeatures().count,
            try await provider.socialTiles().count,
        ]
        XCTAssertFalse(counts.contains(0), "\(counts)")
    }

    func testProductsAreUniqueAndCollectionsPointAtThem() async throws {
        let ids = try await provider.products().map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count)
        let referenced = try await provider.collections().flatMap(\.productIds)
        XCTAssertEqual(Set(referenced).subtracting(ids), [])
    }

    func testEveryReferencedImageIsInTheAssetCatalog() async throws {
        var names = try await provider.products().flatMap { [$0.imageAsset] + $0.images }
        names += try await provider.newArrivals().flatMap(\.images)
        names += try await provider.posts().map(\.image)
        names += try await provider.categories().map(\.image)
        names += try await provider.collections().map(\.image)
        names += try await provider.hero().compactMap(\.imageAsset)
        names += try await provider.homeCollections().compactMap(\.imageAsset)
        names += try await provider.socialTiles().compactMap(\.imageAsset)
        names += try await provider.openFashionFeatures().compactMap(\.iconAsset)

        let missing = Set(names).filter { UIImage(named: $0) == nil }
        XCTAssertEqual(missing, [])
    }

    func testCatalogServesWhateverItsProviderReturns() async {
        let catalog = ProductCatalog(provider: StubProvider(items: [makeProduct(id: "from-stub")]))
        await catalog.refetch()
        XCTAssertEqual(catalog.products.map(\.id), ["from-stub"])
    }

    func testCatalogKeepsItsProductsWhenTheProviderFails() async {
        let catalog = ProductCatalog(provider: RemoteDataProvider())
        let before = catalog.products
        await catalog.refetch()
        XCTAssertFalse(before.isEmpty)
        XCTAssertEqual(catalog.products.map(\.id), before.map(\.id))
    }
}

private struct StubProvider: DataProviding {
    let items: [Product]

    func products() async throws -> [Product] { items }
    func newArrivals() async throws -> [Product] { items }
    func categories() async throws -> [open_fashion.Category] { [] }
    func collections() async throws -> [open_fashion.Collection] { [] }
    func posts() async throws -> [Post] { [] }
    func hero() async throws -> [Hero] { [] }
    func brands() async throws -> [Brand] { [] }
    func homeCollections() async throws -> [HomeCollection] { [] }
    func trendingTags() async throws -> [TrendingTag] { [] }
    func openFashionFeatures() async throws -> [OpenFashionFeature] { [] }
    func socialTiles() async throws -> [SocialTile] { [] }
}
