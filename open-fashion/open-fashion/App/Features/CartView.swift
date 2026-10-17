import SwiftUI

struct CartView: View {
    @EnvironmentObject private var cart: CartStore
    var onCheckout: () -> Void = {}
    var onStartShopping: () -> Void = {}

    var body: some View {
        PageLayout(showsBack: true, showsFooter: false) {
            if cart.items.isEmpty {
                emptyState
            } else {
                filledCart
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: SpacingKey.large.rawValue) {
            Spacer()
            ImageKey.shoppingBag.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 64, height: 64)
                .foregroundColor(.labelText)

            Text("Your bag is empty")
                .appFont(.title)

            Text("Discover pieces you'll love")
                .appFont(.bodyMedium)
                .foregroundColor(.labelText)

            AppButton(title: "Start shopping", tone: .primary) {
                onStartShopping()
            }
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding(SpacingKey.xxLarge.rawValue)
    }

    private var filledCart: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                AppSectionHeader(title: "Your bag")

                VStack(spacing: SpacingKey.large.rawValue) {
                    ForEach(cart.items) { item in
                        CartItemRow(item: item, onChangeQuantity: { newQuantity in
                            cart.setQuantity(id: item.id, newQuantity)
                        }, onDelete: {
                            withAnimation { cart.remove(id: item.id) }
                        })
                    }
                }

                subtotalRow

                AppButton(
                    title: "Checkout",
                    tone: .primary,
                    size: .large,
                    icon: .leading(.shoppingBag)
                ) {
                    onCheckout()
                }
            }
            .padding(.vertical, SpacingKey.xLarge.rawValue)
            .padding(.horizontal, SpacingKey.screenInset.rawValue)
        }
    }

    private var subtotalRow: some View {
        HStack {
            Text("Subtotal").appFont(.bodyMedium)
            Spacer()
            Text(cart.subtotal, format: .currency(code: "USD"))
                .appFont(.price)
        }
        .padding(.vertical, SpacingKey.medium.rawValue)
        .overlay(Rectangle().fill(Color.dividerLine).frame(height: 1), alignment: .top)
    }
}

#Preview("Cart filled") {
    NavigationStack {
        CartView()
    }
    .environmentObject(previewCart())
    .environment(\.appNavigation, AppNavigation())
}

#Preview("Cart empty") {
    NavigationStack {
        CartView()
    }
    .environmentObject(CartStore())
    .environment(\.appNavigation, AppNavigation())
}

private func previewCart() -> CartStore {
    let store = CartStore()
    store.add(ProductCatalog.shared.products[0], size: "M", quantity: 1)
    store.add(ProductCatalog.shared.products[1], size: "L", quantity: 2)
    return store
}