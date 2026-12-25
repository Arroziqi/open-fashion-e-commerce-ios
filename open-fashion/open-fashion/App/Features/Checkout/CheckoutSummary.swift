import SwiftUI

// MARK: - Order Summary

extension CheckoutView {
    var orderSummary: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionHeader("Order Summary")

            VStack(spacing: SpacingKey.medium.rawValue) {
                ForEach(cart.items) { item in
                    HStack {
                        Text("\(item.product.name) × \(item.quantity)")
                            .appFont(.bodySmall)
                            .foregroundColor(.labelText)
                            .lineLimit(1)
                        Spacer()
                        Text(item.lineTotal, format: .currency(code: "USD"))
                            .appFont(.bodySmall)
                    }
                }
            }

            Divider()

            VStack(spacing: SpacingKey.medium.rawValue) {
                totalRow("Subtotal", amount: pricing.subtotal)
                totalRow("Delivery", amount: pricing.deliveryCost)
                if pricing.discount > 0 {
                    totalRow("Discount", amount: -pricing.discount)
                }
                totalRow("Total", amount: pricing.total, emphasized: true)
            }
        }
    }

    func totalRow(_ label: String, amount: Double, emphasized: Bool = false) -> some View {
        HStack {
            Text(label).appFont(emphasized ? .subTitle : .bodyMedium)
            Spacer()
            Text(amount, format: .currency(code: "USD"))
                .appFont(emphasized ? .price : .bodyMedium)
        }
    }
}
