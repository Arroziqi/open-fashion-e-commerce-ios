import SwiftUI

// MARK: - Delivery Address

extension CheckoutView {
    var addressSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionHeader("Delivery Address")

            if profile.addresses.isEmpty {
                VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
                    Text("No address yet. Add one to continue.")
                        .appFont(.bodyMedium)
                        .foregroundColor(.labelText)
                    AppButton(title: "Add address", tone: .secondary, size: .small) {
                        navigation.openRoute(.addAddress)
                    }
                }
            } else {
                VStack(spacing: SpacingKey.medium.rawValue) {
                    ForEach(profile.addresses) { address in
                        addressRow(address)
                    }
                }
                AppButton(title: "Add address", tone: .text, icon: .leading(.plus)) {
                    navigation.openRoute(.addAddress)
                }
            }
        }
    }

    func addressRow(_ address: Address) -> some View {
        let isSelected = selectedAddress?.id == address.id
        return Button {
            withAnimation { selectedAddressID = address.id }
        } label: {
            HStack(alignment: .top, spacing: SpacingKey.medium.rawValue) {
                radio(isSelected)
                VStack(alignment: .leading, spacing: SpacingKey.xSmall.rawValue) {
                    Text("\(address.label) · \(address.fullName)")
                        .appFont(.bodyMedium)
                        .foregroundColor(.titleActive)
                    Text(address.phone).appFont(.bodySmall).foregroundColor(.labelText)
                    Text(address.summary).appFont(.bodySmall).foregroundColor(.labelText)
                }
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.surface)
            .overlay(
                RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue)
                    .stroke(isSelected ? Color.primary : Color.clear, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue))
        }
        .buttonStyle(.plain)
    }
}
