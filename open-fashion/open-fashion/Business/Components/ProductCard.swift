import SwiftUI

struct ProductCard: View {
    enum Mode {
        case grid
        case full
        case list
        case home
        case homeLeading // Home grid layout with left-aligned text
        case wide        // Home "Just for You" large cards (255×390 Figma)
    }

    let product: Product
    var mode: Mode = .grid
    var onFavorite: (() -> Void)? = nil
    var onSelect: (() -> Void)? = nil

    @ObservedObject private var favorites = FavoritesStore.shared

    var body: some View {
        Button {
            onSelect?()
        } label: {
            content(for: mode)
        }
        .buttonStyle(.plain)
        .foregroundColor(.primary)
    }

    // MARK: - Mode layouts

    @ViewBuilder
    private func content(for mode: Mode) -> some View {
        switch mode {
        case .grid: gridContent
        case .full: fullContent
        case .list: listContent
        case .home: homeContent
        case .homeLeading: homeLeadingContent
        case .wide: wideContent
        }
    }

    private var gridContent: some View {
        VStack(alignment: .leading, spacing: SpacingKey.xSmall.rawValue) {
            productImage(165 / 220)
                .overlay(alignment: .bottomTrailing) {
                    favoriteButton(size: 16)
                        .padding(8)
                }

            twoLineName(.bodySmall)

            Text(product.price, format: .currency(code: "USD"))
                .appFont(.price)
                .foregroundColor(.primary)
        }
    }

    private var fullContent: some View {
        VStack(alignment: .leading, spacing: 8) {
            productImage(343 / 457.33)
                .overlay(alignment: .bottomTrailing) {
                    favoriteButton(size: 16)
                        .padding(12)
                }
            Text(product.brand).appFont(.title)
            Text(product.name).appFont(.bodyLarge)
            Text(product.price, format: .currency(code: "USD"))
                .appFont(.price)
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity)
    }

    private var wideContent: some View {
        VStack(alignment: .leading, spacing: SpacingKey.small.rawValue) {
            productImage(255 / 305)
            twoLineName(.bodyMedium, color: .titleActive)
            Text(product.price, format: .currency(code: "USD"))
                .appFont(.price)
                .foregroundColor(.primary)
        }
        .frame(width: 255, alignment: .leading)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var listContent: some View {
        HStack(alignment: .top, spacing: SpacingKey.medium.rawValue) {
            ProductImageView(asset: product.imageAssetName, url: product.imageURL)
                .scaledToFill()
                .frame(width: 100, height: 133.33)
                .clipped()
                .background(Color.surfaceInput)

            VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
                VStack(alignment: .leading, spacing: SpacingKey.xSmall.rawValue) {
                    Text(product.brand)
                        .appFont(.subTitle)
                        .foregroundColor(.titleActive)
                    Text(product.name)
                        .appFont(.bodyMedium)
                        .foregroundColor(.labelText)
                    Text(product.price, format: .currency(code: "USD"))
                        .appFont(.price)
                        .foregroundColor(.primary)
                }

                if let rating = product.rating {
                    AppRating(score: rating)
                }

                HStack(alignment: .center, spacing: SpacingKey.small.rawValue) {
                    HStack(spacing: SpacingKey.xSmall.rawValue) {
                        Text("Size")
                            .appFont(.bodyMedium)
                            .foregroundColor(.labelText)
                        sizePills
                    }

                    Spacer()

                    favoriteButton(size: 16)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.bottom, SpacingKey.small.rawValue)
    }

    private var homeContent: some View {
        VStack(alignment: .center, spacing: 8) {
            fixedImage(width: 165, height: 200)
                .overlay(alignment: .bottomTrailing) {
                    favoriteButton(size: 16)
                        .padding(SpacingKey.small.rawValue)
                }
            VStack(spacing: 6) {
                twoLineName(
                    .bodySmall,
                    color: .bodyText,
                    alignment: .center,
                    frameAlignment: .center
                )
                Text(product.price, format: .currency(code: "USD"))
                    .appFont(.price)
                    .foregroundColor(.primary)
            }
            .frame(maxWidth: .infinity)
        }
    }

    private var homeLeadingContent: some View {
        VStack(alignment: .leading, spacing: 8) {
            fixedImage(width: 165, height: 200)
                .overlay(alignment: .bottomTrailing) {
                    favoriteButton(size: 16)
                        .padding(SpacingKey.small.rawValue)
                }
            VStack(alignment: .leading, spacing: 6) {
                twoLineName(
                    .bodySmall,
                    color: .bodyText,
                    alignment: .leading,
                    frameAlignment: .leading
                )
                Text(product.price, format: .currency(code: "USD"))
                    .appFont(.price)
                    .foregroundColor(.primary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    // MARK: - Parts

    /// Name locked to `lines` line-heights so cards keep identical height.
    /// Short names stay vertically centered inside the reserved box.
    private func twoLineName(
        _ token: TypographyToken,
        color: Color = .labelText,
        alignment: TextAlignment = .leading,
        frameAlignment: Alignment = .leading,
        lines: CGFloat = 2
    ) -> some View {
        Text(product.name)
            .appFont(token)
            .foregroundColor(color)
            .lineLimit(Int(lines))
            .multilineTextAlignment(alignment)
            .frame(minHeight: token.lineHeight * lines)
            .frame(maxWidth: .infinity, alignment: frameAlignment)
    }

    private func productImage(_ ratio: CGFloat) -> some View {
        ProductImageView(asset: product.imageAssetName, url: product.imageURL)
            .scaledToFill()
            .frame(maxWidth: .infinity)
            .aspectRatio(ratio, contentMode: .fit)
            .clipped()
            .background(Color.surfaceInput)
    }

    /// Fixed-size cover image (fills the box, crops overflow).
    private func fixedImage(width: CGFloat, height: CGFloat) -> some View {
        ProductImageView(asset: product.imageAssetName, url: product.imageURL)
            .scaledToFill()
            .frame(width: width, height: height)
            .clipped()
            .background(Color.surfaceInput)
    }

    private func favoriteButton(size: CGFloat) -> some View {
        let isFavorite = favorites.contains(product.id)
        return Button {
            favorites.toggle(product.id)
            onFavorite?()
        } label: {
            (isFavorite ? ImageKey.heartFilled : ImageKey.heart).image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: size, height: size)
                .foregroundColor(isFavorite ? .primary : .iconInk)
                .padding(4)
                .background(Color.surface.opacity(0.7))
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }

    private var sizePills: some View {
        HStack(spacing: SpacingKey.xSmall.rawValue) {
            ForEach(product.sizes, id: \.self) { size in
                Text(size)
                    .font(.custom(AppFont.tenorSans, size: 10))
                    .foregroundColor(.labelText)
                    .frame(width: 24, height: 24)
                    .overlay(Circle().stroke(Color.borderLine, lineWidth: 1))
            }
        }
    }
}

// MARK: - Previews

#Preview("Grid") {
    HStack {
        ProductCard(product: ProductCatalog.shared.products[0], mode: .grid)
    }
    .padding()
}

#Preview("Full") {
    ProductCard(product: ProductCatalog.shared.products[1], mode: .full)
        .padding()
        .frame(width: 375)
}

#Preview("List") {
    ProductCard(product: ProductCatalog.shared.products[0], mode: .list)
        .padding()
        .frame(width: 375)
}

#Preview("Home") {
    ProductCard(product: ProductCatalog.shared.products[2], mode: .home)
        .padding()
}