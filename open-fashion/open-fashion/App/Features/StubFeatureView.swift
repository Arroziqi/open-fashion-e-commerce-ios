import SwiftUI

/// Generic placeholder for features outside the core product flow.
/// Replace with a real screen per BUSINESS_DESIGN.md §2.
struct StubFeatureView: View {
    let title: String
    var note: String = "Not implemented yet — see docs/BUSINESS_DESIGN.md"

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: false) {
            VStack(spacing: SpacingKey.medium.rawValue) {
                Spacer()
                Text(title).appFont(.title)
                Text(note)
                    .appFont(.bodyMedium)
                    .foregroundColor(.labelText)
                    .multilineTextAlignment(.center)
                Spacer()
            }
            .padding(SpacingKey.xxLarge.rawValue)
            .frame(maxWidth: .infinity)
        }
    }

    private func back() {}
}

struct NotFoundView: View {
    var onBackHome: () -> Void = {}

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            VStack(spacing: SpacingKey.medium.rawValue) {
                Spacer()
                Text("404").appFont(.heroAlt)
                Text("Page not found")
                    .appFont(.title)
                Text("The page you're looking for doesn't exist.")
                    .appFont(.bodyMedium)
                    .foregroundColor(.labelText)
                    .multilineTextAlignment(.center)
                AppButton(title: "Back to home", tone: .primary, size: .small) {
                    onBackHome()
                }
                Spacer()
            }
            .padding(SpacingKey.xxLarge.rawValue)
            .frame(maxWidth: .infinity)
        }
    }

    private func back() {}
}

#Preview("Stub") {
    StubFeatureView(title: "Blog")
}

#Preview("404") {
    NotFoundView()
}