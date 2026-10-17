import SwiftUI

/// "Our Story" editorial page with a newsletter sign-up block.
struct OurStoryView: View {
    @State private var email = ""

    private static let heroRatio: CGFloat = 1500 / 956

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                    AppSectionTitle(title: "Our Story")

                    storyCopy

                    heroImage

                    AppSectionTitle(title: "Sign Up")

                    Text("Receive early access to new arrivals, sales, exclusive content, events and much more!")
                        .appFont(.note)
                        .foregroundColor(.placeholderText)
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, SpacingKey.screenInset.rawValue)

                    AppTextField(placeholder: "Email address", text: $email)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .padding(.horizontal, SpacingKey.screenInset.rawValue)

                    AppButton(
                        title: "Submit",
                        tone: .primary,
                        size: .large,
                        icon: .trailing(.forwardArrow)
                    ) {}
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
            }
        }
    }

    private var storyCopy: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            Text("Built for the pieces you live in. Open Fashion closes the gap between runway-inspired design and everyday comfort — one considered knit at a time.")
            Text("From the atelier to your wardrobe, every collection is designed to outlast seasons, not chase them.")
        }
        .appFont(.paragraph)
        .foregroundColor(.bodyText)
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, SpacingKey.screenInset.rawValue)
    }

    private var heroImage: some View {
        FitWidthImageView(
            asset: nil,
            url: URL(string: "https://res.cloudinary.com/xqzqlvwv/image/upload/v1792210103/our-story.png"),
            placeholderRatio: Self.heroRatio
        )
    }

    private func back() {}
}

#Preview("Our Story") {
    NavigationStack {
        OurStoryView()
    }
    .environment(\.appNavigation, AppNavigation())
}
