import SwiftUI

struct PaymentSuccessView: View {
    @EnvironmentObject private var cart: CartStore
    let receipt: OrderReceipt
    var onDone: () -> Void = {}

    var body: some View {
        PageLayout(showsBack: false, showsFooter: false) {
            ScrollView {
                VStack(spacing: SpacingKey.xxLarge.rawValue) {
                    successBadge

                    VStack(spacing: SpacingKey.medium.rawValue) {
                        Text(receipt.pricing.total, format: .currency(code: "USD"))
                            .appFont(.heroAlt)
                        Text("Payment successful")
                            .appFont(.title)
                        Text("Demo order. No payment was taken.")
                            .appFont(.bodySmall)
                            .foregroundColor(.labelText)
                    }

                    receiptBlock

                    VStack(spacing: SpacingKey.medium.rawValue) {
                        AppButton(
                            title: "Continue",
                            tone: .primary,
                            size: .large,
                            icon: .leading(.shoppingBag)
                        ) {
                            onDone()
                        }
                        AppButton(title: "Back to home", tone: .secondary) {
                            onDone()
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding(.vertical, SpacingKey.xxLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
        .onAppear {
            cart.clear()
        }
    }

    private var successBadge: some View {
        ZStack {
            Circle()
                .fill(Color.primary)
                .frame(width: 88, height: 88)
            Image(systemName: "checkmark")
                .font(.system(size: 32, weight: .light))
                .foregroundColor(.surfaceBright)
        }
    }

    private var receiptBlock: some View {
        VStack(spacing: 0) {
            VStack(spacing: SpacingKey.medium.rawValue) {
                ForEach(receipt.items) { item in
                    CartItemRow(item: item, isEditable: false)
                    Divider()
                }
            }
            .padding()

            Rectangle()
                .fill(Color.borderLine)
                .frame(height: 1)
                .padding(.horizontal, SpacingKey.medium.rawValue)

            VStack(spacing: SpacingKey.small.rawValue) {
                amountRow("Subtotal", receipt.pricing.subtotal)
                amountRow("Delivery", receipt.pricing.deliveryCost)
                if receipt.pricing.discount > 0 {
                    amountRow("Discount", -receipt.pricing.discount)
                }
            }
            .padding([.horizontal, .top])

            HStack {
                Text("Total").appFont(.subTitle)
                Spacer()
                Text(receipt.pricing.total, format: .currency(code: "USD")).appFont(.price)
            }
            .padding()
        }
        .background(Color.surface)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue))
    }

    private func amountRow(_ label: String, _ amount: Double) -> some View {
        HStack {
            Text(label)
            Spacer()
            Text(amount, format: .currency(code: "USD"))
        }
        .appFont(.bodySmall)
        .foregroundColor(.labelText)
    }
}

#Preview("Payment success") {
    let store = CartStore()
    store.add(ProductCatalog.shared.products[0], size: "M", quantity: 2)
    let receipt = OrderReceipt(
        items: store.items,
        pricing: CheckoutPricing(subtotal: store.subtotal, delivery: .express, promo: .open10)
    )
    return NavigationStack {
        PaymentSuccessView(receipt: receipt)
    }
    .environmentObject(store)
    .environment(\.appNavigation, AppNavigation())
}
