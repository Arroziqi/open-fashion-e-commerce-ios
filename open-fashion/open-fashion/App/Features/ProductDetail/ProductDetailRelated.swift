import SwiftUI

// MARK: - "You may also like" grid

extension ProductDetailView {
    var relatedSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            AppSectionTitle(title: "You may also like")

            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible())],
                spacing: SpacingKey.cardGap.rawValue
            ) {
                ForEach(relatedProducts) { related in
                    ProductCard(product: related, mode: .homeLeading) {
                        navigation.openProduct(related)
                    }
                }
            }
            .padding(.horizontal, SpacingKey.large.rawValue)
        }
    }

    var relatedProducts: [Product] {
        ProductCatalog.shared.products.filter { $0.id != product.id }.prefix(4).map { $0 }
    }
}
