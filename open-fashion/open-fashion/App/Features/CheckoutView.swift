import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject private var cart: CartStore
    @Environment(\.appNavigation) private var navigation
    var onPay: () -> Void = {}

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: false) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                    AppSectionHeader(title: "Checkout")
                    inputFields
                    cartSummary
                    totals
                    AppButton(
                        title: "Continue to payment",
                        tone: .primary,
                        size: .large,
                        icon: .leading(.shoppingBag)
                    ) {
                        onPay()
                    }
                    HStack(spacing: SpacingKey.medium.rawValue) {
                        AppButton(title: "Add card", tone: .secondary, size: .small) {
                            navigation.openRoute(.addCard)
                        }
                        AppButton(title: "Add address", tone: .secondary, size: .small) {
                            navigation.openRoute(.addAddress)
                        }
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private var inputFields: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            AppTextField(placeholder: "Email address", text: .constant(""))
            AppTextField(placeholder: "Full name", text: .constant(""))
        }
    }

    private var cartSummary: some View {
        VStack(spacing: SpacingKey.large.rawValue) {
            ForEach(cart.items) { item in
                CartItemRow(item: item)
                Divider()
            }
        }
    }

    private var totals: some View {
        VStack(spacing: SpacingKey.medium.rawValue) {
            totalRow("Subtotal", amount: cart.subtotal)
            totalRow("Shipping", amount: 0)
            Divider()
            totalRow("Total", amount: cart.subtotal, emphasized: true)
        }
    }

    private func totalRow(_ label: String, amount: Double, emphasized: Bool = false) -> some View {
        HStack {
            Text(label).appFont(emphasized ? .subTitle : .bodyMedium)
            Spacer()
            Text(amount, format: .currency(code: "USD"))
                .appFont(emphasized ? .price : .bodyMedium)
        }
    }

    private func back() {}
}

#Preview("Checkout") {
    NavigationStack {
        CheckoutView()
    }
    .environmentObject(previewCart())
    .environment(\.appNavigation, AppNavigation())
}

private func previewCart() -> CartStore {
    let store = CartStore()
    store.add(ProductCatalog.shared.products[0], size: "M", quantity: 1)
    store.add(ProductCatalog.shared.products[1], size: "L", quantity: 2)
    return store
}