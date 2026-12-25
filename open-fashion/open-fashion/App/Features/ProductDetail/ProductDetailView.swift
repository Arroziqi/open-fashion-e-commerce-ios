import SwiftUI

struct ProductDetailView: View {
    enum DetailLayout {
        case classic        // Figma `678:1162`
        case gallery        // Figma `695:1265` — L2
    }

    let product: Product
    var layout: DetailLayout = .classic

    @State var selectedSize: String = ""
    @State var selectedColor: String = ""
    @State var expandedPolicies: Set<String> = []
    @State var showAdded = false

    @ObservedObject var favorites = FavoritesStore.shared

    @EnvironmentObject var cart: CartStore
    @Environment(\.appNavigation) var navigation

    var body: some View {
        PageLayout(showsBack: true, showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                    switch layout {
                    case .classic:
                        classicProductBlock
                    case .gallery:
                        galleryProductBlock
                    }
                    addToBasketRow
                    descriptionSection
                    policySection
                    relatedSection
                    AppFooter()
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
            }
            .overlay(alignment: .bottom) {
                if showAdded {
                    addedToast
                }
            }
        }
        .onAppear(perform: seedSelection)
    }

    // MARK: - Figma L1 (`678:1162`)

    var classicProductBlock: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            imageCarousel
                .frame(height: 420)

            summaryBlock
        }
    }

    // MARK: - Figma L2 (`695:1265`)

    var galleryProductBlock: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            imageCarousel
                .frame(height: 380)

            thumbnails
                .padding(.horizontal, SpacingKey.screenInset.rawValue)

            summaryBlock
        }
    }

    var summaryBlock: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            productSummary
            attributeRow
        }
        .padding(.horizontal, SpacingKey.screenInset.rawValue)
    }

    var thumbnails: some View {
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

    // MARK: - Add to basket

    var addToBasketRow: some View {
        HStack(spacing: 0) {
            Button(action: addToCart) {
                HStack(spacing: SpacingKey.small.rawValue) {
                    ImageKey.plus.image
                        .renderingMode(.template)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20, height: 20)
                        .foregroundColor(.buttonText)
                    Text("Add to basket").appFont(.buttonTitle)
                        .foregroundColor(.buttonText)
                    Spacer()
                }
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
                .frame(height: 56)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            Button(action: toggleFavorite) {
                (isFavorite ? ImageKey.heartFilled : ImageKey.heart).image
                    .renderingMode(.template)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 24, height: 24)
                    .foregroundColor(.buttonText)
                    .frame(width: 56, height: 56)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        }
        .frame(maxWidth: .infinity)
        .background(Color.buttonFill)
    }

    var addedToast: some View {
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

    // MARK: - Actions

    func seedSelection() {
        if selectedSize.isEmpty {
            selectedSize = product.sizes.first ?? ""
        }
        if selectedColor.isEmpty {
            selectedColor = colorOptions.first ?? ""
        }
        if expandedPolicies.isEmpty {
            expandedPolicies = ["shipping"]
        }
    }

    func toggleFavorite() {
        favorites.toggle(product.id)
    }

    func togglePolicy(_ id: String) {
        if expandedPolicies.contains(id) {
            expandedPolicies.remove(id)
        } else {
            expandedPolicies.insert(id)
        }
    }

    func addToCart() {
        guard !selectedSize.isEmpty else { return }
        cart.add(product, size: selectedSize, color: selectedColor.isEmpty ? nil : selectedColor)
        withAnimation { showAdded = true }
        Task {
            try? await Task.sleep(nanoseconds: 1_400_000_000)
            withAnimation { showAdded = false }
        }
    }
}
