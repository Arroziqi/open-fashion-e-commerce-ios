import SwiftUI

/// Section heading: title over the belt divider, no gap, centered.
struct AppSectionTitle: View {
    let title: String
    var dividerWidth: CGFloat = 125
    var diamondStyle: AppDivider.DiamondStyle = .outline

    var body: some View {
        VStack(spacing: 10) {
            Text(title)
                .appStyle(.title)
                .foregroundColor(.titleActive)
            AppDivider(width: dividerWidth, diamondStyle: diamondStyle)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
    }
}

#Preview("AppSectionTitle") {
    VStack(spacing: SpacingKey.xxLarge.rawValue) {
        AppSectionTitle(title: "New Arrival")
        AppSectionTitle(title: "@Trending")
    }
    .padding(.vertical, SpacingKey.large.rawValue)
}
