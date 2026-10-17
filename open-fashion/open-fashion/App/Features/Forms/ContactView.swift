import SwiftUI

/// Contact channels laid out vertically: icon over copy over an optional CTA,
/// closing with the shared app footer.
struct ContactView: View {
    private struct Channel: Identifiable {
        let id: String
        let icon: ImageKey
        let text: String
        let actionTitle: String?
    }

    private let channels: [Channel] = [
        Channel(
            id: "chat",
            icon: .chatMessage,
            text: "Need an ASAP answer? Contact us via chat, 24/7! For existing furniture orders, please call us.",
            actionTitle: "Chat with us"
        ),
        Channel(
            id: "text",
            icon: .addMessage,
            text: "You can text us at 800-309-2622 – or click on the “text us” link below on your mobile device. Please allow the system to acknowledge a simple greeting (even “Hi” will do!) before providing your question/order details. Consent is not required for any purchase. Message and data rates may apply. Text messaging may not be available via all carriers.",
            actionTitle: "Text us"
        ),
        Channel(
            id: "social",
            icon: .twitter,
            text: "To send us a private or direct message, like @Open Fashion on Facebook or follow us on Twitter. We’ll get back to you ASAP. Please include your name, order number, and email address for a faster response!",
            actionTitle: nil
        )
    ]

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            ScrollView {
                VStack(alignment: .center, spacing: 59) {
                    AppSectionTitle(title: "Contact us")

                    ForEach(channels) { channel in
                        channelBlock(channel)
                    }

                    AppFooter()
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
            }
        }
    }

    private func channelBlock(_ channel: Channel) -> some View {
        VStack(alignment: .center, spacing: SpacingKey.large.rawValue) {
            channel.icon.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50, height: 50)
                .foregroundColor(.primary)

            Text(channel.text)
                .appFont(.bodyMedium)
                .foregroundColor(.bodyText)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)

            if let actionTitle = channel.actionTitle {
                AppButton(title: actionTitle, tone: .primary, size: .small) {}
            }
        }
        .frame(maxWidth: .infinity)
    }

    private func back() {}
}

#Preview("Contact") {
    NavigationStack {
        ContactView()
    }
    .environment(\.appNavigation, AppNavigation())
}
