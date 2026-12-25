import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject var cart: CartStore
    @ObservedObject var profile = ProfileStore.shared
    @Environment(\.appNavigation) var navigation

    var onPay: (OrderReceipt) -> Void = { _ in }

    @State var selectedAddressID: UUID?
    @State var delivery: DeliveryOption = .standard
    @State var payment: PaymentMethod = .card
    @State var promoCode = ""
    @State var promo: PromoCode?
    @State var promoRejected = false
    @State var showsAddressError = false

    var selectedAddress: Address? {
        if let id = selectedAddressID, let match = profile.addresses.first(where: { $0.id == id }) {
            return match
        }
        return profile.addresses.first
    }

    var pricing: CheckoutPricing {
        CheckoutPricing(subtotal: cart.subtotal, delivery: delivery, promo: promo)
    }

    var body: some View {
        PageLayout(showsBack: true, showsFooter: false) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                    AppSectionTitle(title: "Checkout")

                    addressSection
                    deliverySection
                    promoSection
                    paymentSection
                    orderSummary

                    if showsAddressError {
                        Text("Add a delivery address to continue.")
                            .appFont(.bodySmall)
                            .foregroundColor(.primaryDark)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }

                    AppButton(
                        title: "Continue to payment",
                        tone: .primary,
                        size: .large,
                        icon: .leading(.shoppingBag)
                    ) {
                        pay()
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
        .onAppear {
            if selectedAddressID == nil { selectedAddressID = profile.addresses.first?.id }
            if selectedAddress != nil { showsAddressError = false }
        }
    }

    // MARK: - Shared helpers

    func sectionHeader(_ title: String) -> some View {
        Text(title).appFont(.subTitle)
    }

    func radio(_ isSelected: Bool) -> some View {
        ZStack {
            Circle()
                .stroke(isSelected ? Color.primary : Color.borderLine, lineWidth: 1)
                .frame(width: 20, height: 20)
            if isSelected {
                Circle().fill(Color.primary).frame(width: 10, height: 10)
            }
        }
    }

    func applyPromo() {
        guard !promoCode.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        withAnimation {
            promo = PromoCode(code: promoCode)
            promoRejected = promo == nil
        }
    }

    func pay() {
        guard selectedAddress != nil else {
            withAnimation { showsAddressError = true }
            return
        }
        onPay(OrderReceipt(items: cart.items, pricing: pricing))
    }
}
