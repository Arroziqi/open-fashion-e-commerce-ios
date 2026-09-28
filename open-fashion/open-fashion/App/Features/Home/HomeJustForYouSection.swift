import SwiftUI

/// Just for You horizontal carousel (375×531).
struct HomeJustForYouSection: View {
    @Environment(\.appNavigation) private var navigation

    private var products: [Product] { ProductCatalog.shared.products }

    var body: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            Text("JUST FOR YOU").appStyle(.title)
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top, SpacingKey.large.rawValue)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(products) { product in
                        ProductCard(product: product, mode: .wide, onSelect: {
                            navigation.openProduct(product)
                        })
                    }
                }
                .padding(.horizontal, SpacingKey.large.rawValue)
            }
        }
        .padding(.bottom, SpacingKey.large.rawValue)
    }
}

#Preview("HomeJustForYouSection") {
    ScrollView {
        HomeJustForYouSection()
    }
    .environment(\.appNavigation, AppNavigation())
}
