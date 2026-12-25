import SwiftUI

// MARK: - Delivery

extension CheckoutView {
    var deliverySection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionHeader("Delivery")

            VStack(spacing: SpacingKey.medium.rawValue) {
                ForEach(DeliveryOption.allCases) { option in
                    deliveryRow(option)
                }
            }
        }
    }

    func deliveryRow(_ option: DeliveryOption) -> some View {
        let isSelected = delivery == option
        return Button {
            withAnimation { delivery = option }
        } label: {
            HStack(spacing: SpacingKey.medium.rawValue) {
                radio(isSelected)
                option.icon.image
                    .renderingMode(.template)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 24, height: 24)
                    .foregroundColor(.iconInk)
                VStack(alignment: .leading, spacing: SpacingKey.xxSmall.rawValue) {
                    Text(option.title).appFont(.bodyMedium).foregroundColor(.titleActive)
                    Text(option.detail).appFont(.bodySmall).foregroundColor(.labelText)
                }
                Spacer()
                Text(option.cost, format: .currency(code: "USD"))
                    .appFont(.price)
                    .foregroundColor(option.cost == 0 ? .primary : .titleActive)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.surface)
            .clipShape(RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Promo

extension CheckoutView {
    var promoSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionHeader("Promo")

            HStack(spacing: SpacingKey.medium.rawValue) {
                AppTextField(placeholder: "Promo code", text: $promoCode)
                    .textInputAutocapitalization(.characters)
                AppButton(title: "Apply", tone: .secondary, size: .small) {
                    applyPromo()
                }
            }

            if pricing.discount > 0 {
                Text("Promo applied: you save \(pricing.discount, format: .currency(code: "USD"))")
                    .appFont(.bodySmall)
                    .foregroundColor(.primaryDark)
            } else {
                Text(promoRejected ? "That code isn't valid. Try \(PromoCode.open10.rawValue)." : "Demo code: \(PromoCode.open10.rawValue)")
                    .appFont(.bodySmall)
                    .foregroundColor(promoRejected ? .primaryDark : .labelText)
            }
        }
    }
}

// MARK: - Payment

extension CheckoutView {
    var paymentSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionHeader("Payment Method")

            VStack(spacing: SpacingKey.medium.rawValue) {
                ForEach(PaymentMethod.allCases) { method in
                    paymentRow(method)
                }
            }

            AppButton(title: "Add card", tone: .text, icon: .leading(.plus)) {
                navigation.openRoute(.addCard)
            }
        }
    }

    func paymentRow(_ method: PaymentMethod) -> some View {
        let isSelected = payment == method
        return Button {
            withAnimation { payment = method }
        } label: {
            HStack(spacing: SpacingKey.medium.rawValue) {
                radio(isSelected)
                Text(method.title).appFont(.bodyMedium).foregroundColor(.titleActive)
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.surface)
            .clipShape(RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue))
        }
        .buttonStyle(.plain)
    }
}
