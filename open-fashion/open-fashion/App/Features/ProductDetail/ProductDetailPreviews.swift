import SwiftUI

// MARK: - Previews

#Preview("Product detail L1") {
    NavigationStack {
        ProductDetailView(product: ProductCatalog.shared.products[0], layout: .classic)
    }
    .environmentObject(CartStore())
    .environment(\.appNavigation, AppNavigation())
}

#Preview("Product detail L2") {
    NavigationStack {
        ProductDetailView(product: ProductCatalog.shared.products[0], layout: .gallery)
    }
    .environmentObject(CartStore())
    .environment(\.appNavigation, AppNavigation())
}
