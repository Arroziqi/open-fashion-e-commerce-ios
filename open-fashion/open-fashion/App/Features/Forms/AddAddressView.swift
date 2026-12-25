import SwiftUI

struct AddAddressView: View {
    @State private var name = ""
    @State private var phone = ""
    @State private var address = ""
    @State private var city = ""
    @State private var label: String = "Home"
    @State private var showsError = false

    @ObservedObject private var profile = ProfileStore.shared
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        PageLayout(showsBack: true, showsFooter: false) {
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

                    if showsError {
                        Text("Enter a name, street address and city.")
                            .appFont(.bodySmall)
                            .foregroundColor(.primaryDark)
                    }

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
        let required = [name, address, city].map { $0.trimmingCharacters(in: .whitespaces) }
        guard !required.contains("") else {
            withAnimation { showsError = true }
            return
        }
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
}

#Preview("Add address") {
    NavigationStack {
        AddAddressView()
    }
    .environment(\.appNavigation, AppNavigation())
}