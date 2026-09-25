import SwiftUI

struct AppSectionHeader: View {
    let title: String
    var subtitle: String? = nil
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: SpacingKey.xSmall.rawValue) {
                Text(title).appFont(.title)
                if let subtitle {
                    Text(subtitle)
                        .appFont(.bodySmall)
                        .foregroundColor(.labelText)
                }
            }
            Spacer()
            if let actionTitle, let action {
                Button(action: action) {
                    HStack(spacing: SpacingKey.xSmall.rawValue) {
                        Text(actionTitle).appFont(.subTitle)
                        ImageKey.forwardArrow.image
                            .renderingMode(.template)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 14, height: 14)
                            .foregroundColor(.titleActive)
                    }
                }
                .buttonStyle(.plain)
                .foregroundColor(.titleActive)
            }
        }
    }
}

#Preview("AppSectionHeader") {
    VStack(spacing: SpacingKey.xxLarge.rawValue) {
        AppSectionHeader(title: "New Arrivals")
        AppSectionHeader(title: "You may also like", subtitle: "Handpicked just for you", actionTitle: "View all") {}
    }
    .padding()
}