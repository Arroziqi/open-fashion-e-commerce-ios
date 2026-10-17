import Combine
import Foundation

struct CartItem: Identifiable, Hashable {
    let id = UUID()
    let product: Product
    var size: String
    var quantity: Int
}

@MainActor
final class CartStore: ObservableObject {
    nonisolated static let shared: CartStore = MainActor.assumeIsolated { CartStore() }

    @Published private(set) var items: [CartItem] = []

    var count: Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    var subtotal: Double {
        items.reduce(0) { $0 + $1.product.price * Double($1.quantity) }
    }

    func add(_ product: Product, size: String, quantity: Int = 1) {
        if let index = items.firstIndex(where: { $0.product.id == product.id && $0.size == size }) {
            items[index].quantity = min(items[index].quantity + quantity, 99)
        } else {
            items.append(CartItem(product: product, size: size, quantity: quantity))
        }
    }

    func setQuantity(id: UUID, _ quantity: Int) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }
        items[index].quantity = min(max(quantity, 0), 99)
        if items[index].quantity == 0 {
            items.remove(at: index)
        }
    }

    func remove(id: UUID) {
        items.removeAll { $0.id == id }
    }

    func clear() {
        items.removeAll()
    }
}