import SwiftUI

struct CategoryView: View {
    @State private var mode: CategoryMode
    @State private var selectedGender = "All"
    private let itemsPerPage = 6
    @State private var currentPage = 1
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
    ]

    init(initialMode: CategoryMode = .grid) {
        _mode = State(initialValue: initialMode)
    }


    @Environment(\.appNavigation) private var navigation

    private var allProducts: [Product] { ProductCatalog.shared.products }

    /// Filter options are derived from the product data (`gender` field).
    private var genderFilters: [String] {
        let values = Set(allProducts.compactMap(\.gender))
        return ["All"] + values.sorted()
    }

    private var filteredProducts: [Product] {
        selectedGender == "All" ? allProducts : allProducts.filter { $0.gender == selectedGender }
    }

    private var pageCount: Int {
        max(1, Int(ceil(Double(filteredProducts.count) / Double(itemsPerPage))))
    }

    private var pagedProducts: [Product] {
        let start = (currentPage - 1) * itemsPerPage
        let end = min(start + itemsPerPage, filteredProducts.count)
        guard start < filteredProducts.count else { return [] }
        return Array(filteredProducts[start..<end])
    }

    private var products: [Product] { pagedProducts }

    var body: some View {
        PageLayout(showsBack: true, showsFooter: true) {
            ScrollView {
                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                        header
                        activeFilterRow
                        productGrid

                        AppPagination(pageCount: pageCount, currentPage: currentPage) { page in
                            withAnimation { currentPage = page }
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                    }
                    .padding(.vertical, SpacingKey.xLarge.rawValue)
                    .padding(.horizontal, SpacingKey.screenInset.rawValue)

                    AppFooter()
                }
            }
        }
        .onChange(of: selectedGender) { _, _ in
            currentPage = 1
        }
    }

    // MARK: - Header

    private var header: some View {
        HStack(alignment: .center) {
            Text("Category").appFont(.title)

            Spacer()

            HStack(spacing: SpacingKey.large.rawValue) {
                filterButton
                viewToggleButton
            }
        }
    }

    private var filterButton: some View {
        Menu {
            ForEach(genderFilters, id: \.self) { gender in
                Button(gender) { selectedGender = gender }
            }
        } label: {
            icon(.filter, tint: selectedGender == "All" ? .iconInk : .primary)
        }
    }

    /// Active filter shown as a removable pill under the title.
    @ViewBuilder
    private var activeFilterRow: some View {
        if selectedGender != "All" {
            AppTag(label: selectedGender, style: .border, showsClose: true) {
                withAnimation { selectedGender = "All" }
            }
        }
    }

    /// Single button: each tap flips between the grid and list layouts.
    private var viewToggleButton: some View {
        Button {
            withAnimation { mode = mode == .grid ? .list : .grid }
        } label: {
            icon(mode == .grid ? .gridView : .listView, tint: .iconInk)
        }
        .buttonStyle(.plain)
    }

    private func icon(_ key: ImageKey, tint: Color) -> some View {
        key.image
            .renderingMode(.template)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 24, height: 24)
            .foregroundColor(tint)
    }

    // MARK: - Grid

    @ViewBuilder
    private var productGrid: some View {
        switch mode {
        case .grid:
            LazyVGrid(columns: columns, spacing: SpacingKey.cardGap.rawValue) {
                ForEach(products) { product in
                    ProductCard(product: product, mode: .grid) {
                        navigation.openProduct(product)
                    }
                }
            }
        case .full:
            LazyVStack(spacing: SpacingKey.xLarge.rawValue) {
                ForEach(products.prefix(4)) { product in
                    ProductCard(product: product, mode: .full) {
                        navigation.openProduct(product)
                    }
                }
            }
        case .list:
            LazyVStack(spacing: SpacingKey.large.rawValue) {
                ForEach(products) { product in
                    ProductCard(product: product, mode: .list) {
                        navigation.openProduct(product)
                    }
                }
            }
        }
    }
}

#Preview("Category grid") {
    NavigationStack {
        CategoryView(initialMode: .grid)
    }
    .environment(\.appNavigation, AppNavigation())
}
