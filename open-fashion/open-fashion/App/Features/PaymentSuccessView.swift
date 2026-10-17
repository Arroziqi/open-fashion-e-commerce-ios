import SwiftUI

struct PaymentSuccessView: View {
    @EnvironmentObject private var cart: CartStore
    var onDone: () -> Void = {}

    @State private var items: [CartItem] = []
    @State private var total: Double = 0

    var body: some View {
        PageLayout(showsBack: false, showsFooter: false) {
            ScrollView {
                VStack(spacing: SpacingKey.xxLarge.rawValue) {
                    successBadge

                    VStack(spacing: SpacingKey.medium.rawValue) {
                        Text(total, format: .currency(code: "USD"))
                            .appFont(.heroAlt)
                        Text("Payment successful")
                            .appFont(.title)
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
            if items.isEmpty {
                items = cart.items
                total = cart.subtotal
                cart.clear()
            }
        }
    }

    private var successBadge: some View {
        ZStack {
            Circle()
                .fill(Color.primary)
                .frame(width: 88, height: 88)
            ImageKey.forwardArrow.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 32, height: 32)
                .rotationEffect(.degrees(45))
                .foregroundColor(.surfaceBright)
        }
    }

    private var receiptBlock: some View {
        VStack(spacing: 0) {
            VStack(spacing: SpacingKey.medium.rawValue) {
                ForEach(items) { item in
                    CartItemRow(item: item)
                    Divider()
                }
            }
            .padding()

            Rectangle()
                .fill(Color.borderLine)
                .frame(height: 1)
                .padding(.horizontal, SpacingKey.medium.rawValue)

            HStack {
                Text("Total").appFont(.subTitle)
                Spacer()
                Text(total, format: .currency(code: "USD")).appFont(.price)
            }
            .padding()
        }
        .background(Color.surface)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue))
    }
}

#Preview("Payment success") {
    NavigationStack {
        PaymentSuccessView(onDone: {})
    }
    .environmentObject(previewCart())
    .environment(\.appNavigation, AppNavigation())
}

private func previewCart() -> CartStore {
    let store = CartStore()
    store.add(ProductCatalog.shared.products[0], size: "M", quantity: 2)
    return store
}