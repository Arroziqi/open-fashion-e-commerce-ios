import Combine
import XCTest
@testable import open_fashion

@MainActor
final class CartStoreTests: XCTestCase {
    private var cart: CartStore!

    override func setUp() async throws {
        cart = CartStore()
    }

    func testStartsEmpty() {
        XCTAssertTrue(cart.items.isEmpty)
        XCTAssertEqual(cart.count, 0)
        XCTAssertEqual(cart.subtotal, 0)
    }

    func testSameVariantRaisesQuantity() {
        cart.add(makeProduct(), size: "M", color: "#000000")
        cart.add(makeProduct(), size: "M", color: "#000000", quantity: 2)
        XCTAssertEqual(cart.items.map(\.quantity), [3])
    }

    func testDifferentSizeOrColorIsANewLine() {
        cart.add(makeProduct(), size: "M", color: "#000000")
        cart.add(makeProduct(), size: "S", color: "#000000")
        cart.add(makeProduct(), size: "M", color: "#FFFFFF")
        XCTAssertEqual(cart.items.count, 3)
        XCTAssertEqual(cart.count, 3)
    }

    func testCountAndSubtotalFollowQuantity() {
        cart.add(makeProduct(id: "a", price: 120), size: "M", quantity: 2)
        cart.add(makeProduct(id: "b", price: 35.5), size: "S")
        XCTAssertEqual(cart.count, 3)
        XCTAssertEqual(cart.subtotal, 275.5, accuracy: 0.001)
    }

    func testQuantityIsCappedOnBothPaths() {
        cart.add(makeProduct(), size: "M", quantity: 500)
        XCTAssertEqual(cart.count, CartStore.maxQuantity)
        cart.add(makeProduct(), size: "M")
        XCTAssertEqual(cart.count, CartStore.maxQuantity)
        cart.setQuantity(id: cart.items[0].id, 1_000)
        XCTAssertEqual(cart.count, CartStore.maxQuantity)
    }

    func testAddingNothingDoesNothing() {
        cart.add(makeProduct(), size: "M", quantity: 0)
        cart.add(makeProduct(), size: "M", quantity: -1)
        XCTAssertTrue(cart.items.isEmpty)
    }

    func testZeroOrNegativeQuantityRemovesTheLine() {
        cart.add(makeProduct(id: "a"), size: "M")
        cart.add(makeProduct(id: "b"), size: "M")
        cart.setQuantity(id: cart.items[0].id, 0)
        XCTAssertEqual(cart.items.map(\.product.id), ["b"])
        cart.setQuantity(id: cart.items[0].id, -3)
        XCTAssertTrue(cart.items.isEmpty)
    }

    func testUnknownIDIsIgnored() {
        cart.add(makeProduct(), size: "M")
        cart.setQuantity(id: UUID(), 5)
        cart.remove(id: UUID())
        XCTAssertEqual(cart.count, 1)
    }

    func testRemoveAndClear() {
        cart.add(makeProduct(id: "a"), size: "M")
        cart.add(makeProduct(id: "b"), size: "M")
        cart.remove(id: cart.items[0].id)
        XCTAssertEqual(cart.items.map(\.product.id), ["b"])
        cart.clear()
        XCTAssertTrue(cart.items.isEmpty)
    }

    func testChangesArePublishedToTheViews() {
        var updates = 0
        let subscription = cart.objectWillChange.sink { updates += 1 }
        cart.add(makeProduct(), size: "M")
        cart.clear()
        XCTAssertEqual(updates, 2)
        subscription.cancel()
    }
}
