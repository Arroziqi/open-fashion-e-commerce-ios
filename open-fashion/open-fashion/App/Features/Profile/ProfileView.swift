import PhotosUI
import SwiftUI

/// Personal info + avatar + saved addresses. Edits commit to `ProfileStore.shared`
/// via the Save button.
struct ProfileView: View {
    @ObservedObject var profile = ProfileStore.shared

    @Environment(\.appNavigation) var navigation

    @State var fullName = ""
    @State var email = ""
    @State var phone = ""
    @State var gender = ""
    @State var avatarData: Data?
    @State var avatarItem: PhotosPickerItem?
    @State var showSaved = false

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                    AppSectionTitle(title: "Profile")

                    avatarPicker

                    VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                        Text("Personal Information").appFont(.subTitle)
                        AppTextField(placeholder: "Full name", text: $fullName)
                        AppTextField(placeholder: "Email address", text: $email)
                            .textContentType(.emailAddress)
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                        AppTextField(placeholder: "Phone number", text: $phone)
                            .keyboardType(.phonePad)
                        AppTextField(placeholder: "Gender", text: $gender)
                    }

                    addressSection

                    AppButton(title: "Save", tone: .primary, size: .large) {
                        save()
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
            .overlay(alignment: .bottom) {
                if showSaved {
                    savedToast
                }
            }
        }
        .onAppear(perform: loadProfile)
        .onChange(of: avatarItem) { _, item in
            Task {
                if let data = try? await item?.loadTransferable(type: Data.self) {
                    avatarData = data
                }
            }
        }
    }

    var savedToast: some View {
        Text("Profile saved")
            .appFont(.bodyMedium)
            .foregroundColor(.buttonText)
            .padding(.horizontal, SpacingKey.large.rawValue)
            .padding(.vertical, SpacingKey.medium.rawValue)
            .background(Color.buttonFill)
            .clipShape(Capsule())
            .padding(.bottom, SpacingKey.large.rawValue)
            .transition(.move(edge: .bottom).combined(with: .opacity))
    }

    // MARK: - Actions

    func loadProfile() {
        fullName = profile.fullName
        email = profile.email
        phone = profile.phone
        gender = profile.gender
        avatarData = profile.avatarData
    }

    func save() {
        profile.update(
            fullName: fullName,
            email: email,
            phone: phone,
            gender: gender,
            avatarData: avatarData
        )
        withAnimation { showSaved = true }
        Task {
            try? await Task.sleep(nanoseconds: 1_400_000_000)
            withAnimation { showSaved = false }
        }
    }

    private func back() {}
}
