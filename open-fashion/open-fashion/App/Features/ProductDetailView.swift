import SwiftUI

struct ProductDetailView: View {
    enum DetailLayout {
        case classic        // Figma `678:1162`
        case gallery        // Figma `695:1265` — L2
    }

    let product: Product
    var layout: DetailLayout = .classic

    @State private var selectedSize: String = ""
    @State private var quantity = 1
    @State private var showAdded = false

    @EnvironmentObject private var cart: CartStore
    @Environment(\.appNavigation) private var navigation

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                    switch layout {
                    case .classic:
                        classicProductBlock
                    case .gallery:
                        galleryProductBlock
                    }
                    serviceBlock
                    relatedSection
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
            .overlay(alignment: .bottom) {
                if showAdded {
                    addedToast
                }
            }
        }
    }

    // MARK: - Figma L1 (`678:1162`)

    private var classicProductBlock: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            galleryImage(product.primaryImage)
                .frame(height: 420)

            productSummary
            sizePicker
            quantityRow
            addButton
        }
    }

    // MARK: - Figma L2 (`695:1265`)

    private var galleryProductBlock: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            galleryImage(product.primaryImage)
                .frame(height: 380)

            thumbnails

            productSummary
            sizePicker
            quantityRow
            addButton
        }
    }

    private var thumbnails: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: SpacingKey.small.rawValue) {
                ForEach(Array(product.images.enumerated()), id: \.offset) { _, asset in
                    ProductImageView(
                        asset: Product.bundledImageAsset(asset),
                        url: Product.remoteImageURL(asset)
                    )
                    .scaledToFill()
                    .frame(width: 64, height: 64)
                    .clipped()
                    .background(Color.surfaceInput)
                }
            }
        }
    }

    // MARK: - Shared parts

    private var productSummary: some View {
        VStack(alignment: .leading, spacing: SpacingKey.small.rawValue) {
            if let tag = product.tag {
                Text(tag).appFont(.subTitle)
            }
            Text(product.brand).appFont(.subTitle)
            Text(product.name).appFont(.bodyMedium)
                .foregroundColor(.labelText)

            HStack(spacing: SpacingKey.small.rawValue) {
                Text(product.price, format: .currency(code: "USD"))
                    .appFont(.price)
                    .foregroundColor(.primary)
                if let rating = product.rating {
                    Spacer()
                    AppRating(score: rating)
                }
            }
        }
    }

    private var sizePicker: some View {
        VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
            Text("Size").appFont(.subTitle)
            AppSizeSelector(sizes: product.sizes, selected: selectedSize) { size in
                selectedSize = size
            }
        }
    }

    private var quantityRow: some View {
        VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
            Text("Quantity").appFont(.subTitle)
            AppQuantityStepper(quantity: quantity, minValue: 1) { value in
                quantity = value
            }
        }
    }

    private var addButton: some View {
        AppButton(
            title: "Add to basket",
            tone: .primary,
            size: .large,
            icon: .both(.plus, .heart)
        ) {
            addToCart()
        }
    }

    private var serviceBlock: some View {
        VStack(spacing: 0) {
            serviceRow(icon: .tag, title: "COD Policy")
            serviceRow(icon: .refresh, title: "Return Policy")
            careRow
        }
        .background(Color.surface)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue))
    }

    private func serviceRow(icon: ImageKey, title: String) -> some View {
        HStack(spacing: SpacingKey.medium.rawValue) {
            icon.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(.iconInk)
            Text(title).appFont(.bodyMedium)
            Spacer()
            ImageKey.forwardArrow.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 20, height: 20)
                .foregroundColor(.labelText)
        }
        .padding()
        .overlay(Rectangle().fill(Color.dividerLine).frame(height: 1), alignment: .bottom)
    }

    private var careRow: some View {
        HStack(spacing: SpacingKey.medium.rawValue) {
            ImageKey.truck.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(.iconInk)
            Text("Free Flat Rate Shipping")
                .appFont(.bodyMedium)
                .lineLimit(1)
            Spacer()
            HStack(spacing: SpacingKey.small.rawValue) {
                ForEach([ImageKey.doNotBleach, .doNotTumbleDry, .ironLowTemp], id: \.self) { icon in
                    icon.image
                        .renderingMode(.template)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 26, height: 26)
                        .foregroundColor(.iconInk)
                }
            }
        }
        .padding()
    }

    private var relatedSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            AppSectionHeader(title: "You may also like")
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: SpacingKey.large.rawValue) {
                    ForEach(relatedProducts) { related in
                        ProductCard(product: related, mode: .grid) {
                            navigation.openProduct(related)
                        }
                    }
                }
            }
        }
    }

    private var relatedProducts: [Product] {
        ProductCatalog.shared.products.filter { $0.id != product.id }.prefix(3).map { $0 }
    }

    private func galleryImage(_ value: String) -> some View {
        ProductImageView(
            asset: Product.bundledImageAsset(value),
            url: Product.remoteImageURL(value)
        )
        .scaledToFill()
        .frame(maxWidth: .infinity)
        .clipped()
        .background(Color.surfaceInput)
    }

    private var addedToast: some View {
        Text("Added to basket")
            .appFont(.bodyMedium)
            .foregroundColor(.buttonText)
            .padding(.horizontal, SpacingKey.large.rawValue)
            .padding(.vertical, SpacingKey.medium.rawValue)
            .background(Color.buttonFill)
            .clipShape(Capsule())
            .padding(.bottom, SpacingKey.large.rawValue)
            .transition(.move(edge: .bottom).combined(with: .opacity))
    }

    private func addToCart() {
        guard !selectedSize.isEmpty else { return }
        cart.add(product, size: selectedSize, quantity: quantity)
        withAnimation { showAdded = true }
        Task {
            try? await Task.sleep(nanoseconds: 1_400_000_000)
            withAnimation { showAdded = false }
        }
    }

    private func back() {}
}

// MARK: - Previews

#Preview("Product detail L1") {
    NavigationStack {
        ProductDetailView(product: ProductCatalog.shared.products[0], layout: .classic)
    }
    .environmentObject(CartStore())
    .environment(\.appNavigation, AppNavigation())
}

#Preview("Product detail L2") {
    NavigationStack {
        ProductDetailView(product: ProductCatalog.shared.products[0], layout: .gallery)
    }
    .environmentObject(CartStore())
    .environment(\.appNavigation, AppNavigation())
}