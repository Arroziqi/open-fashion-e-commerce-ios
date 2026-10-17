import SwiftUI

// MARK: - Saved addresses

extension ProfileView {
    var addressSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            HStack {
                Text("Saved Addresses").appFont(.subTitle)
                Spacer()
                Button {
                    navigation.openRoute(.addAddress)
                } label: {
                    Text("Add").appFont(.bodyMedium).foregroundColor(.primary)
                }
                .buttonStyle(.plain)
            }

            if profile.addresses.isEmpty {
                Text("No saved address yet.")
                    .appFont(.bodyMedium)
                    .foregroundColor(.labelText)
            } else {
                VStack(spacing: SpacingKey.medium.rawValue) {
                    ForEach(profile.addresses) { address in
                        addressRow(address)
                    }
                }
            }
        }
    }

    private func addressRow(_ address: Address) -> some View {
        HStack(alignment: .top, spacing: SpacingKey.medium.rawValue) {
            VStack(alignment: .leading, spacing: SpacingKey.xSmall.rawValue) {
                Text("\(address.label) · \(address.fullName)")
                    .appFont(.bodyMedium)
                    .foregroundColor(.titleActive)
                Text(address.phone).appFont(.bodySmall).foregroundColor(.labelText)
                Text(address.summary).appFont(.bodySmall).foregroundColor(.labelText)
            }
            Spacer()
            Button {
                withAnimation { profile.removeAddress(id: address.id) }
            } label: {
                ImageKey.close.image
                    .renderingMode(.template)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16, height: 16)
                    .foregroundColor(.labelText)
            }
            .buttonStyle(.plain)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.surface)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadiusToken.medium.rawValue))
    }
}
