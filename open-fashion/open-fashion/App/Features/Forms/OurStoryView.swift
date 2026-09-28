import SwiftUI

struct OurStoryView: View {
    @State private var email = ""

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                    heroImage

                    VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
                        Text("Our Story").appFont(.title)
                        Text("Built for the pieces you live in. Open Fashion closes the gap between runway-inspired design and everyday comfort — one considered knit at a time.")
                            .appFont(.bodyLarge)
                            .foregroundColor(.bodyText)
                            .lineSpacing(SpacingKey.large.rawValue)
                        Text("From the atelier to your wardrobe, every collection is designed to outlast seasons, not chase them.")
                            .appFont(.bodyLarge)
                            .foregroundColor(.bodyText)
                            .lineSpacing(SpacingKey.large.rawValue)
                    }

                    subscribeBlock
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private var heroImage: some View {
        Image("productHome")
            .resizable()
            .scaledToFill()
            .frame(height: 300)
            .frame(maxWidth: .infinity)
            .clipped()
            .background(Color.surfaceInput)
    }

    private var subscribeBlock: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            AppSectionHeader(title: "Join the list")
            AppTextField(placeholder: "Email address", text: $email)
                .textContentType(.emailAddress)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
            AppButton(title: "Subscribe", tone: .primary, size: .large) {}
        }
    }

    private func back() {}
}

#Preview("Our Story") {
    NavigationStack {
        OurStoryView()
    }
    .environment(\.appNavigation, AppNavigation())
}