import SwiftUI

struct AddAddressView: View {
    @State private var name = ""
    @State private var phone = ""
    @State private var address = ""
    @State private var city = ""
    @State private var label: String = "Home"

    @ObservedObject private var profile = ProfileStore.shared
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: false) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                    AppSectionHeader(title: "Add New Address")

                    VStack(spacing: SpacingKey.xLarge.rawValue) {
                        AppTextField(placeholder: "Full name", text: $name)
                        AppTextField(placeholder: "Phone number", text: $phone)
                            .keyboardType(.phonePad)
                        AppTextField(placeholder: "Street address", text: $address)
                        AppTextField(placeholder: "City", text: $city)
                    }

                    saveAsRow

                    AppButton(title: "Save address", tone: .primary, size: .large) {
                        save()
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private var saveAsRow: some View {
        VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
            Text("Save as").appFont(.subTitle)
            HStack(spacing: SpacingKey.small.rawValue) {
                ForEach(["Home", "Work", "Other"], id: \.self) { tag in
                    AppTag(label: tag, style: label == tag ? .fill : .border)
                        .onTapGesture { label = tag }
                }
            }
        }
    }

    private func save() {
        guard !name.isEmpty, !address.isEmpty else { return }
        profile.addAddress(
            Address(
                label: label,
                fullName: name,
                phone: phone,
                line: address,
                city: city
            )
        )
        dismiss()
    }

    private func back() {}
}

#Preview("Add address") {
    NavigationStack {
        AddAddressView()
    }
    .environment(\.appNavigation, AppNavigation())
}