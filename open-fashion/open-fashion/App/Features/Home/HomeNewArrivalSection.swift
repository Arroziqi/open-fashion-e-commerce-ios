import SwiftUI

/// New Arrival grid with category tabs (375×736).
struct HomeNewArrivalSection: View {
    @Environment(\.appNavigation) private var navigation

    @State private var selectedTab = Self.tabs.first ?? "All"

    private static let allTab = "All"

    /// Sourced from the `newArrivals` dummy endpoint (REST simulation).
    private var allProducts: [Product] { NewArrivalCatalog.shared.products }

    private var products: [Product] {
        let filtered: [Product]
        if selectedTab == Self.allTab {
            filtered = allProducts
        } else {
            filtered = allProducts.filter {
                $0.categoryId?.caseInsensitiveCompare(selectedTab) == .orderedSame
            }
        }
        return Array(filtered.prefix(4))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            AppSectionTitle(title: "New Arrival")
                .padding(.top, 14)

            AppTabRow(tabs: Self.tabs, selected: selectedTab) { tab in
                withAnimation(.easeInOut(duration: 0.2)) { selectedTab = tab }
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

            AppButton(title: "Explore More", tone: .text, icon: .trailing(.forwardArrow)) {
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
