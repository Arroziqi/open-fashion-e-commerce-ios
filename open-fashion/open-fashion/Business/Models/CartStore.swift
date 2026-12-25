import Combine
import Foundation

struct CartItem: Identifiable, Hashable {
    let id = UUID()
    let product: Product
    var size: String
    var color: String?
    var quantity: Int

    var lineTotal: Double { product.price * Double(quantity) }
}

@MainActor
final class CartStore: ObservableObject {
    nonisolated static let shared: CartStore = MainActor.assumeIsolated { CartStore() }

    static let maxQuantity = 99

    @Published private(set) var items: [CartItem] = []

    var count: Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    var subtotal: Double {
        items.reduce(0) { $0 + $1.lineTotal }
    }

    /// Adding the same product, size and color again raises the quantity of the existing line.
    func add(_ product: Product, size: String, color: String? = nil, quantity: Int = 1) {
        guard quantity > 0 else { return }
        if let index = items.firstIndex(where: { 
            $0.product.id == product.id && $0.size == size && $0.color == color
        }) {
            items[index].quantity = min(items[index].quantity + quantity, Self.maxQuantity)
        } else {
            items.append(CartItem(product: product, size: size, color: color, quantity: min(quantity, Self.maxQuantity)))
        }
    }

    func setQuantity(id: UUID, _ quantity: Int) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }
        items[index].quantity = min(max(quantity, 0), Self.maxQuantity)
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