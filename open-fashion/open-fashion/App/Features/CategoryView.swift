import SwiftUI

struct CategoryView: View {
    @State private var mode: CategoryMode
    @State private var selectedTag: String = ""
    let tags = ["Women", "Men", "Kids", "#2021"]

    @Environment(\.appNavigation) private var navigation

    private var products: [Product] { ProductCatalog.shared.products }

    init(initialMode: CategoryMode = .grid) {
        _mode = State(initialValue: initialMode)
    }

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
    ]

    var body: some View {
        PageLayout(showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                    AppSectionHeader(title: "Category")

                    filterBar

                    productGrid

                    AppPagination(pageCount: 5, currentPage: 1)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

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
                    VStack(spacing: SpacingKey.large.rawValue) {
                        ProductCard(product: product, mode: .list) {
                            navigation.openProduct(product)
                        }
                        Divider()
                    }
                }
            }
        }
    }

    private var filterBar: some View {
        HStack(alignment: .center, spacing: SpacingKey.small.rawValue) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: SpacingKey.small.rawValue) {
                    ForEach(tags, id: \.self) { tag in
                        AppTag(label: tag, style: selectedTag == tag ? .fill : .border)
                            .onTapGesture { selectedTag = selectedTag == tag ? "" : tag }
                    }
                }
                .padding(.vertical, 2)
            }

            HStack(spacing: SpacingKey.xSmall.rawValue) {
                modeToggle(.grid, icon: .gridView)
                modeToggle(.full, icon: .gallery)
                modeToggle(.list, icon: .listView)
            }
        }
    }

    private func modeToggle(_ target: CategoryMode, icon: ImageKey) -> some View {
        Button {
            withAnimation { mode = target }
        } label: {
            icon.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(mode == target ? .primary : .iconInk)
        }
        .buttonStyle(.plain)
    }
}

#Preview("Category grid") {
    NavigationStack {
        CategoryView(initialMode: .grid)
    }
    .environment(\.appNavigation, AppNavigation())
}