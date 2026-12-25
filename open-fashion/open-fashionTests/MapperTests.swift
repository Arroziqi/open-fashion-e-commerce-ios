import XCTest
@testable import open_fashion

@MainActor
final class MapperTests: XCTestCase {
    func testProductMapsEveryField() throws {
        let product = try decode(ProductDTO.self, """
        {"id":"a","brand":"OF Studio","name":"Coat","price":175.5,"currency":"USD","image":"main",
         "images":["one","two"],"tag":"New","rating":4.5,"ratingCount":12,"isNew":true,"sizes":["S"],
         "colors":["#000000"],"categoryId":"jackets","gender":"Men","description":"Warm","care":["Wash cold"],
         "descriptions":[{"title":"Fit","body":"Regular"}]}
        """).toDomain()

        XCTAssertEqual(product.id, "a")
        XCTAssertEqual(product.brand, "OF Studio")
        XCTAssertEqual(product.name, "Coat")
        XCTAssertEqual(product.price, 175.5)
        XCTAssertEqual(product.imageAsset, "main")
        XCTAssertEqual(product.images, ["one", "two"])
        XCTAssertEqual(product.tag, "New")
        XCTAssertEqual(product.rating, 4.5)
        XCTAssertEqual(product.ratingCount, 12)
        XCTAssertTrue(product.isNew)
        XCTAssertEqual(product.sizes, ["S"])
        XCTAssertEqual(product.colors, ["#000000"])
        XCTAssertEqual(product.categoryId, "jackets")
        XCTAssertEqual(product.gender, "Men")
        XCTAssertEqual(product.description, "Warm")
        XCTAssertEqual(product.care, ["Wash cold"])
        XCTAssertEqual(product.descriptions.map(\.title), ["Fit"])
        XCTAssertEqual(product.descriptions.map(\.body), ["Regular"])
    }

    func testProductFillsInMissingOptionalFields() throws {
        let product = try decode(ProductDTO.self, """
        {"id":"a","brand":"b","name":"n","price":1,"image":"main","images":[],"sizes":[]}
        """).toDomain()

        XCTAssertEqual(product.images, ["main"], "falls back to the main image")
        XCTAssertFalse(product.isNew)
        XCTAssertEqual(product.colors, [])
        XCTAssertEqual(product.care, [])
        XCTAssertEqual(product.descriptions, [])
        XCTAssertNil(product.rating)
    }

    func testProductWithoutPriceIsRejected() {
        XCTAssertThrowsError(try decode(ProductDTO.self, """
        {"id":"a","brand":"b","name":"n","image":"main","images":[],"sizes":[]}
        """))
    }

    func testImageSourceIsEitherRemoteOrBundled() {
        XCTAssertEqual(Product.remoteImageURL("https://example.com/a.jpg")?.host(), "example.com")
        XCTAssertNil(Product.bundledImageAsset("https://example.com/a.jpg"))
        XCTAssertNil(Product.remoteImageURL("knitRust"))
        XCTAssertEqual(Product.bundledImageAsset("knitRust"), "knitRust")
        XCTAssertNil(Product.bundledImageAsset(""))
    }

    func testHeroPrefersRemoteImage() throws {
        let remote = try decode(HeroDTO.self, """
        {"id":"h","title":"T","cta":"Go","imageUrl":"https://example.com/h.jpg","imageAsset":"heroField"}
        """).toDomain()
        XCTAssertNotNil(remote.imageURL)
        XCTAssertNil(remote.imageAsset)

        let bundled = try decode(HeroDTO.self, """
        {"id":"h","title":"T","cta":"Go","imageUrl":null,"imageAsset":"heroField"}
        """).toDomain()
        XCTAssertNil(bundled.imageURL)
        XCTAssertEqual(bundled.imageAsset, "heroField")
    }

    func testHomeCollectionLayoutAndDefaults() throws {
        let padded = try decode(HomeCollectionDTO.self, #"{"id":"c","layout":"padded"}"#).toDomain()
        XCTAssertEqual(padded.layout, .padded)
        XCTAssertEqual(padded.title, "")
        XCTAssertEqual(padded.order, 0)

        let unknown = try decode(HomeCollectionDTO.self, #"{"id":"c","layout":"mosaic"}"#).toDomain()
        XCTAssertEqual(unknown.layout, .fullBleed)
    }

    func testBrandIgnoresNonHttpLogo() throws {
        let brand = try decode(BrandDTO.self, #"{"id":"b","name":"Studio","logoUrl":"studio.png"}"#).toDomain()
        XCTAssertNil(brand.logoURL)
    }
}
