import SwiftUI

// MARK: - Previews

#Preview("Checkout") {
    NavigationStack {
        CheckoutView()
    }
    .environmentObject(previewCart())
    .environment(\.appNavigation, AppNavigation())
}

private func previewCart() -> CartStore {
    let store = CartStore()
    store.add(ProductCatalog.shared.products[0], size: "M", quantity: 1)
    store.add(ProductCatalog.shared.products[1], size: "L", quantity: 2)
    return store
}
