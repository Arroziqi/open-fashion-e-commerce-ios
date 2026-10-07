import SwiftUI

/// New Arrival grid with category tabs (375×736).
struct HomeNewArrivalSection: View {
    @Environment(\.appNavigation) private var navigation

    private var products: [Product] { Array(ProductCatalog.shared.products.prefix(4)) }
    @State private var selectedTab = Self.tabs.first ?? "All"

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            AppSectionTitle(title: "New Arrival")
                .padding(.top, 14)

            AppTabRow(tabs: Self.tabs, selected: selectedTab) { tab in
                selectedTab = tab
            }
            .padding(.top, SpacingKey.large.rawValue)
            .padding(.bottom, SpacingKey.medium.rawValue)

            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible())],
                spacing: SpacingKey.cardGap.rawValue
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

    private static let tabs = ["All", "Apparel", "Dress", "Tshirt", "Bag"]
}

#Preview("HomeNewArrivalSection") {
    ScrollView {
        HomeNewArrivalSection()
    }
    .environment(\.appNavigation, AppNavigation())
}
