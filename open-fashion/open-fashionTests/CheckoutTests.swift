import XCTest
@testable import open_fashion

@MainActor
final class CheckoutTests: XCTestCase {
    func testTotalAddsDelivery() {
        let pricing = CheckoutPricing(subtotal: 240, delivery: .express)
        XCTAssertEqual(pricing.discount, 0)
        XCTAssertEqual(pricing.total, 248)
    }

    func testPromoDiscountsGoodsButNotDelivery() {
        let pricing = CheckoutPricing(subtotal: 200, delivery: .sameDay, promo: .open10)
        XCTAssertEqual(pricing.discount, 20)
        XCTAssertEqual(pricing.total, 195)
    }

    func testDiscountIsRoundedToCents() {
        let pricing = CheckoutPricing(subtotal: 35.55, delivery: .standard, promo: .open10)
        XCTAssertEqual(pricing.discount, 3.56, accuracy: 0.0001)
        XCTAssertEqual(pricing.total, 31.99, accuracy: 0.0001)
    }

    func testPromoCodeParsing() {
        XCTAssertEqual(PromoCode(code: " open10 "), .open10)
        XCTAssertNil(PromoCode(code: "OPEN50"))
        XCTAssertNil(PromoCode(code: ""))
    }

    // `async` on purpose: releasing a main-actor class outside a task crashes in
    // the Swift runtime's back-deployed isolated deinit. App stores are never released.
    func testReceiptSurvivesClearingTheCart() async {
        let cart = CartStore()
        cart.add(makeProduct(price: 100), size: "M", quantity: 2)
        let receipt = OrderReceipt(
            items: cart.items,
            pricing: CheckoutPricing(subtotal: cart.subtotal, delivery: .express, promo: .open10)
        )
        cart.clear()
        XCTAssertEqual(receipt.items.map(\.quantity), [2])
        XCTAssertEqual(receipt.pricing.total, 188)
    }
}

@MainActor
final class ProductSearchTests: XCTestCase {
    private var products: [Product] {
        [
            makeProduct(id: "knit"),
            makeProduct(id: "suit", name: "Navy suit jacket", categoryId: "jackets", gender: "Men"),
            makeProduct(id: "coat", name: "Mustard coat", categoryId: "jackets"),
        ]
    }

    func testMatchesNameAndCategoryIgnoringCase() {
        XCTAssertEqual(products.matching("RUST").map(\.id), ["knit"])
        XCTAssertEqual(products.matching("jacket").map(\.id), ["suit", "coat"])
    }

    func testEveryWordMustMatch() {
        XCTAssertEqual(products.matching("navy jacket").map(\.id), ["suit"])
        XCTAssertEqual(products.matching("navy coat"), [])
    }

    func testGenderNarrowsResults() {
        XCTAssertEqual(products.matching("jacket", gender: "Women").map(\.id), ["coat"])
    }

    func testBlankQueryMatchesNothing() {
        XCTAssertEqual(products.matching("   "), [])
    }
}
