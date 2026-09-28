import SwiftUI

/// New Arrival grid with category tabs (375×736).
struct HomeNewArrivalSection: View {
    @Environment(\.appNavigation) private var navigation

    private var products: [Product] { Array(ProductCatalog.shared.products.prefix(4)) }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("NEW ARRIVAL").appStyle(.heroAlt)
                .frame(maxWidth: .infinity)
                .padding(.top, 14)

            tabRow
                .padding(.top, SpacingKey.large.rawValue)
                .padding(.bottom, SpacingKey.medium.rawValue)

            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible())],
                spacing: 0
            ) {
                ForEach(products) { product in
                    ProductCard(product: product, mode: .home, onSelect: {
                        navigation.openProduct(product)
                    })
                }
            }
            .padding(.horizontal, SpacingKey.large.rawValue)

            AppButton(title: "Load more", tone: .secondary, size: .small) {
                navigation.openCategory()
            }
            .frame(maxWidth: .infinity)
            .padding(.top, SpacingKey.large.rawValue)
            .padding(.bottom, SpacingKey.xLarge.rawValue)
        }
        .padding(.top, SpacingKey.large.rawValue)
    }

    private var tabRow: some View {
        HStack(spacing: SpacingKey.xLarge.rawValue) {
            ForEach(Self.tabs, id: \.self) { tab in
                Text(tab)
                    .appFont(.label)
                    .foregroundColor(tab == "All" ? .primary : .labelText)
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private static let tabs = ["All", "Apparel", "Dress", "Tshirt", "Bag"]
}

#Preview("HomeNewArrivalSection") {
    ScrollView {
        HomeNewArrivalSection()
    }
    .environment(\.appNavigation, AppNavigation())
}
