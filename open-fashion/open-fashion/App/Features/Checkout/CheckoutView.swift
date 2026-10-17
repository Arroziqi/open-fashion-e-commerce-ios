import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject var cart: CartStore
    @ObservedObject var profile = ProfileStore.shared
    @Environment(\.appNavigation) var navigation

    var onPay: () -> Void = {}

    @State var selectedAddressID: UUID?
    @State var delivery: DeliveryOption = .standard
    @State var payment: PaymentMethod = .card
    @State var promoCode = ""
    @State var discount: Double = 0

    var selectedAddress: Address? {
        if let id = selectedAddressID, let match = profile.addresses.first(where: { $0.id == id }) {
            return match
        }
        return profile.addresses.first
    }

    var subtotal: Double { cart.subtotal }
    var deliveryCost: Double { delivery.cost }
    var total: Double { max(0, subtotal - discount) + deliveryCost }

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: false) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                    AppSectionTitle(title: "Checkout")

                    addressSection
                    deliverySection
                    promoSection
                    paymentSection
                    orderSummary

                    AppButton(
                        title: "Continue to payment",
                        tone: .primary,
                        size: .large,
                        icon: .leading(.shoppingBag)
                    ) {
                        onPay()
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
        .onAppear {
            if selectedAddressID == nil { selectedAddressID = profile.addresses.first?.id }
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
        let code = promoCode.trimmingCharacters(in: .whitespaces)
        guard !code.isEmpty else { return }
        withAnimation { discount = subtotal * 0.1 }
    }

    private func back() {}
}
