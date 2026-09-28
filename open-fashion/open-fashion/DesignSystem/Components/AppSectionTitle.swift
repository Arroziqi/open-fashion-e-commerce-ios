import SwiftUI

/// Section heading: title over the belt divider, no gap, centered.
struct AppSectionTitle: View {
    let title: String
    var dividerWidth: CGFloat = 125

    var body: some View {
        VStack(spacing: 0) {
            Text(title)
                .appStyle(.title)
                .foregroundColor(.titleActive)
            AppDivider(width: dividerWidth)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview("AppSectionTitle") {
    VStack(spacing: SpacingKey.xxLarge.rawValue) {
        AppSectionTitle(title: "New Arrival")
        AppSectionTitle(title: "@Trending")
    }
    .padding(.vertical, SpacingKey.large.rawValue)
}
