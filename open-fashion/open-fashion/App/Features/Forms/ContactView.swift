import SwiftUI

struct ContactView: View {
    private let channels: [(icon: ImageKey, title: String, detail: String)] = [
        (.call, "Customer service", "+60 825 876"),
        (.location, "Find a store", "Kuala Lumpur · Jakarta · Singapore"),
        (.forward, "Write to us", "support@openui.design"),
    ]

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                    AppSectionHeader(title: "Contact us")

                    VStack(spacing: SpacingKey.medium.rawValue) {
                        ForEach(channels, id: \.title) { channel in
                            contactRow(channel)
                        }
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private func contactRow(_ channel: (icon: ImageKey, title: String, detail: String)) -> some View {
        HStack(spacing: SpacingKey.medium.rawValue) {
            channel.icon.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(.iconInk)

            VStack(alignment: .leading, spacing: SpacingKey.xSmall.rawValue) {
                Text(channel.title).appFont(.bodyMedium)
                Text(channel.detail)
                    .appFont(.bodySmall)
                    .foregroundColor(.labelText)
            }

            Spacer()

            AppButton(title: "Chat with us", tone: .primary, size: .small) {}
        }
        .appCard(padding: EdgeInsets(
            top: SpacingKey.large.rawValue,
            leading: SpacingKey.large.rawValue,
            bottom: SpacingKey.large.rawValue,
            trailing: SpacingKey.large.rawValue
        ))
    }

    private func back() {}
}

#Preview("Contact") {
    NavigationStack {
        ContactView()
    }
    .environment(\.appNavigation, AppNavigation())
}