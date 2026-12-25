import SwiftUI

struct AppFooter: View {
    private let contactLines = ["Demo store", "Orders are simulated and never shipped"]

    var body: some View {
        VStack(spacing: 0) {
            socialIconRow
                .padding(.top, SpacingKey.xLarge.rawValue)
                .padding(.bottom, SpacingKey.xLarge.rawValue)

            AppDivider()
                .padding(.horizontal, SpacingKey.screenInset.rawValue)

            contactBlock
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

    private var copyrightBar: some View {
        Text("UI kit design by OpenUI")
            .appFont(.label)
            .foregroundColor(.labelText)
            .frame(maxWidth: .infinity)
            .frame(height: 45.25)
            .background {
                Color.borderLine
                    .ignoresSafeArea(edges: .bottom)
            }
    }
}

#Preview("Footer") {
    AppFooter()
}