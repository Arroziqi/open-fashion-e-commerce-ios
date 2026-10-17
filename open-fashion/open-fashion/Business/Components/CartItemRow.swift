import SwiftUI

struct CartItemRow: View {
    let item: CartItem
    var onChangeQuantity: (Int) -> Void = { _ in }
    var onDelete: () -> Void = {}

    var body: some View {
        HStack(alignment: .top, spacing: SpacingKey.medium.rawValue) {
            ProductImageView(asset: item.product.imageAssetName, url: item.product.imageURL)
                .scaledToFill()
                .frame(width: 100, height: 133.33)
                .clipped()
                .background(Color.surfaceInput)

            VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(item.product.brand).appFont(.subTitle)
                    Text(item.product.name)
                        .appFont(.bodySmall)
                        .foregroundColor(.labelText)
                        .lineLimit(2)
                }

                AppQuantityStepper(quantity: item.quantity, minValue: 1) { newValue in
                    onChangeQuantity(newValue)
                }

                Text(item.product.price, format: .currency(code: "USD"))
                    .appFont(.price)
                    .foregroundColor(.primary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Button(action: onDelete) {
                ImageKey.close.image
                    .renderingMode(.template)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16, height: 16)
                    .foregroundColor(.labelText)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, SpacingKey.small.rawValue)
    }
}

#Preview("CartItemRow") {
    VStack {
        CartItemRow(item: CartItem(product: ProductCatalog.shared.products[0], size: "M", quantity: 1))
        Divider()
        CartItemRow(item: CartItem(product: ProductCatalog.shared.products[1], size: "L", quantity: 2))
    }
    .padding()
}