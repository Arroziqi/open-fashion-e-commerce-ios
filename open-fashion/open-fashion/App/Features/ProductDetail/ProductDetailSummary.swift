import SwiftUI

// MARK: - Summary (name, price, rating) + Color / Size row

extension ProductDetailView {
    var productSummary: some View {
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

    var attributeRow: some View {
        HStack(alignment: .center) {
            attributeGroup(title: "Color") {
                HStack(spacing: SpacingKey.small.rawValue) {
                    ForEach(colorOptions, id: \.self) { hex in
                        colorSwatch(hex)
                    }
                }
            }

            Spacer(minLength: SpacingKey.large.rawValue)

            attributeGroup(title: "Size") {
                HStack(spacing: SpacingKey.small.rawValue) {
                    ForEach(product.sizes, id: \.self) { size in
                        sizeSwatch(size)
                    }
                }
            }
        }
    }

    func attributeGroup<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        HStack(spacing: SpacingKey.small.rawValue) {
            Text(title)
                .appFont(.label)
                .foregroundColor(.labelText)
            content()
        }
    }

    func colorSwatch(_ hex: String) -> some View {
        let selected = selectedColor == hex
        return Button {
            selectedColor = hex
        } label: {
            ZStack {
                Circle()
                    .fill(Color(hex: hex))
                    .frame(width: 16, height: 16)
                if selected {
                    Circle()
                        .stroke(Color.primary, lineWidth: 1)
                        .frame(width: 22, height: 22)
                }
            }
            .frame(width: 22, height: 22)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    func sizeSwatch(_ size: String) -> some View {
        let selected = selectedSize == size
        return Button {
            selectedSize = size
        } label: {
            ZStack {
                Circle()
                    .stroke(Color.borderLine, lineWidth: 1)
                    .frame(width: 24, height: 24)
                Text(size)
                    .font(.custom(AppFont.tenorSans, size: 10))
                    .foregroundColor(.labelText)
                if selected {
                    Circle()
                        .stroke(Color.primary, lineWidth: 1)
                        .frame(width: 30, height: 30)
                }
            }
            .frame(width: 30, height: 30)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    var colorOptions: [String] {
        product.colors.isEmpty ? Self.fallbackColors : product.colors
    }

    var isFavorite: Bool {
        favorites.contains(product.id)
    }
}

extension ProductDetailView {
    static let fallbackColors = ["#1F1F1F", "#DD8560", "#E8D5C4"]
}
