import SwiftUI

extension View {
    /// Card surface with the Figma card shadow (soft, multi-layer approximation).
    func appCard(
        cornerRadius: CGFloat = CornerRadiusToken.small.rawValue,
        padding: EdgeInsets = EdgeInsets(top: 12, leading: 12, bottom: 12, trailing: 12)
    ) -> some View {
        self
            .padding(padding)
            .background(Color.surface)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .shadow(color: .black.opacity(0.07), radius: 24, x: 0, y: 12)
            .shadow(color: .black.opacity(0.04), radius: 4, x: 0, y: 2)
    }

    /// Full-width hairline divider using the divider token.
    func appDivider(color: Color = .dividerLine) -> some View {
        VStack(spacing: 0) {
            self
            Rectangle()
                .fill(color)
                .frame(height: 1)
        }
    }
}

#Preview("appCard") {
    VStack {
        Text("Card content")
            .appFont(.bodyMedium)
            .appCard(padding: EdgeInsets(top: SpacingKey.large.rawValue, leading: SpacingKey.large.rawValue, bottom: SpacingKey.large.rawValue, trailing: SpacingKey.large.rawValue))
    }
    .padding()
    .background(Color.background)
}