import SwiftUI

struct SearchView: View {
    @State private var query = ""
    @State private var selectedTag: String = ""

    @Environment(\.appNavigation) private var navigation

    private var products: [Product] { ProductCatalog.shared.products }

    private var hasQuery: Bool { !query.trimmingCharacters(in: .whitespaces).isEmpty }

    private var results: [Product] {
        products.matching(query, gender: selectedTag.isEmpty ? nil : selectedTag)
    }

    var body: some View {
        PageLayout(showsBack: true, showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                    AppSearchField(placeholder: "Search", text: $query)
                        .padding(.top, SpacingKey.small.rawValue)

                    if hasQuery {
                        searchChips
                        if results.isEmpty {
                            Text("No pieces match “\(query)”.")
                                .appFont(.bodyMedium)
                                .foregroundColor(.labelText)
                        } else {
                            resultsGrid
                        }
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
                    ForEach(["Women", "Men"], id: \.self) { tag in
                        AppTag(label: tag, style: selectedTag == tag ? .fill : .border)
                            .onTapGesture { selectedTag = selectedTag == tag ? "" : tag }
                    }
                }
                .padding(.vertical, 2)
            }
        }
    }

    private var resultsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: SpacingKey.cardGap.rawValue) {
            ForEach(results) { product in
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
                ForEach(["Dress", "Jacket", "Bag"], id: \.self) { term in
                    Button { query = term } label: { AppTag(label: term, style: .fill) }
                        .buttonStyle(.plain)
                }
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: SpacingKey.large.rawValue) {
                    ForEach(products) { product in
                        ProductCard(product: product, mode: .grid) {
                            navigation.openProduct(product)
                        }
                        .frame(width: 165)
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