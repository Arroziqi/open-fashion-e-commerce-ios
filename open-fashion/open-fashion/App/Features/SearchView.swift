import SwiftUI

struct SearchView: View {
    @State private var query = ""
    @State private var selectedTag: String = ""

    @Environment(\.appNavigation) private var navigation

    private var products: [Product] { ProductCatalog.shared.products }

    private var hasResults: Bool { !query.isEmpty }

    var body: some View {
        PageLayout(showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                    AppSearchField(placeholder: "Dress", text: $query)
                        .padding(.top, SpacingKey.small.rawValue)

                    if hasResults {
                        searchChips
                        resultsGrid
                        AppPagination(pageCount: 5, currentPage: 1)
                            .frame(maxWidth: .infinity, alignment: .center)
                    } else {
                        recentSearches
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private var searchChips: some View {
        HStack(spacing: SpacingKey.small.rawValue) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: SpacingKey.small.rawValue) {
                    ForEach(["Women", "Men", "Kids"], id: \.self) { tag in
                        AppTag(label: tag, style: selectedTag == tag ? .fill : .border)
                            .onTapGesture { selectedTag = selectedTag == tag ? "" : tag }
                    }
                }
                .padding(.vertical, 2)
            }
            ImageKey.filter.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(.iconInk)
        }
    }

    private var resultsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: SpacingKey.cardGap.rawValue) {
            ForEach(products) { product in
                ProductCard(product: product, mode: .grid) {
                    navigation.openProduct(product)
                }
            }
        }
    }

    private var recentSearches: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            AppSectionHeader(title: "Recent Searches")
            HStack(spacing: SpacingKey.small.rawValue) {
                AppTag(label: "Dress", style: .fill, showsClose: true) {}
                AppTag(label: "Cardigan", style: .fill, showsClose: true) {}
                AppTag(label: "Boucle", style: .fill, showsClose: true) {}
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: SpacingKey.large.rawValue) {
                    ForEach(products) { product in
                        ProductCard(product: product, mode: .grid) {
                            navigation.openProduct(product)
                        }
                    }
                }
            }
        }
    }
}

#Preview("Search") {
    NavigationStack {
        SearchView()
    }
    .environment(\.appNavigation, AppNavigation())
}