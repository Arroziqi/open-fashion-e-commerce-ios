import SwiftUI

struct AppFooter: View {
    var links: [String] = ["About", "Contact", "Blog"]
    var contactLines: [String] = ["support@openui.design", "+60 825 876", "08:00 - 22:00 - Everyday"]
    var copyright: String = "Copyright© OpenUI All Rights Reserved."

    var body: some View {
        VStack(spacing: 0) {
            BrandLogo(height: 24)
                .padding(.top, 24)
                .padding(.bottom, SpacingKey.large.rawValue)

            VStack(spacing: SpacingKey.medium.rawValue) {
                ForEach(contactLines, id: \.self) { line in
                    Text(line)
                        .appFont(.bodyLarge)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.bodyText)
                }
            }

            HStack(spacing: SpacingKey.xxxLarge.rawValue) {
                ForEach(links, id: \.self) { link in
                    Text(link)
                        .appFont(.buttonTitle)
                        .foregroundColor(.titleActive)
                }
            }
            .padding(.vertical, SpacingKey.large.rawValue)

            Rectangle()
                .fill(Color.borderLine.opacity(0.4))
                .frame(height: 1)

            Text(copyright)
                .appFont(.label)
                .foregroundColor(.labelText)
                .padding(.vertical, SpacingKey.medium.rawValue)
        }
        .frame(maxWidth: .infinity)
        .background(Color.surface)
    }
}

#Preview("Footer") {
    AppFooter()
}