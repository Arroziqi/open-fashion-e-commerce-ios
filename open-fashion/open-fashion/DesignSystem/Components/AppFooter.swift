import SwiftUI

struct AppFooter: View {
    private let contactLines = ["support@openui.design", "+60 825 876", "08:00 - 22:00 - Everyday"]
    private let links: [(title: String, route: AppRoute)] = [
        ("About", .ourStory),
        ("Contact", .contact),
        ("Blog", .blogList)
    ]

    @Environment(\.appNavigation) private var navigation

    var body: some View {
        VStack(spacing: 0) {
            socialIconRow
                .padding(.top, SpacingKey.xLarge.rawValue)
                .padding(.bottom, SpacingKey.xLarge.rawValue)

            AppDivider()
                .padding(.horizontal, SpacingKey.screenInset.rawValue)

            contactBlock
                .padding(.top, SpacingKey.xLarge.rawValue)

            menuRow
                .padding(.top, SpacingKey.xLarge.rawValue)
                .padding(.bottom, SpacingKey.xLarge.rawValue)

            copyrightBar
        }
    }

    private var socialIconRow: some View {
        HStack(spacing: 45) {
            appIcon(.x, size: 24)
            appIcon(.instagram, size: 24)
            appIcon(.youtube, size: 24)
        }
        .frame(maxWidth: .infinity)
    }

    private var contactBlock: some View {
        VStack(spacing: SpacingKey.medium.rawValue) {
            ForEach(contactLines, id: \ .self) { line in
                Text(line)
                    .appFont(.bodyLarge)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.bodyText)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private var menuRow: some View {
        HStack(spacing: 45) {
            ForEach(links, id: \.title) { link in
                Button {
                    navigation.openRoute(link.route)
                } label: {
                    Text(link.title)
                        .appFont(.buttonTitle)
                        .foregroundColor(.titleActive)
                }
                .buttonStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private var copyrightBar: some View {
        Text(" Copyright© OpenUI All Rights Reserved. ")
            .appFont(.label)
            .foregroundColor(.labelText)
            .frame(maxWidth: .infinity)
            .frame(height: 45.25)
            .background(Color(hex: "C4C4C4"))
    }
}

#Preview("Footer") {
    AppFooter()
}