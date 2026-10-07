import SwiftUI

struct CollectionDetailView: View {
    let collection: Collection

    @Environment(\.appNavigation) private var navigation

    private var products: [Product] {
        let catalog = ProductCatalog.shared.products
        guard !collection.productIds.isEmpty else { return catalog }
        let ids = Set(collection.productIds)
        let matched = catalog.filter { ids.contains($0.id) }
        return matched.isEmpty ? catalog : matched
    }

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                    hero

                    VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                        AppSectionHeader(title: "You may also like")
                        LazyVGrid(
                            columns: [GridItem(.flexible()), GridItem(.flexible())],
                            spacing: SpacingKey.cardGap.rawValue
                        ) {
                            ForEach(products) { product in
                                ProductCard(product: product, mode: .grid) {
                                    navigation.openProduct(product)
                                }
                            }
                        }
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private var hero: some View {
        ZStack(alignment: .bottomLeading) {
            Image(collection.image)
                .resizable()
                .scaledToFill()
                .frame(height: 300)
                .frame(maxWidth: .infinity)
                .clipped()

            LinearGradient(
                colors: [.black.opacity(0.6), .clear],
                startPoint: .bottom, endPoint: .top
            )

            VStack(alignment: .leading, spacing: SpacingKey.xSmall.rawValue) {
                Text(collection.title).appFont(.title)
                Text(collection.subtitle)
                    .appFont(.bodySmall)
                    .foregroundColor(.white.opacity(0.85))
            }
            .padding()
            .foregroundColor(.white)
        }
    }

    private func back() {}
}

#Preview("Collection detail") {
    NavigationStack {
        CollectionDetailView(collection: CollectionCatalog.shared.collections[0])
    }
    .environment(\.appNavigation, AppNavigation())
}