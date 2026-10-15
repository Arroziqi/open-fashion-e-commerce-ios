import SwiftUI

/// Reusable template-rendered icon button (tintable, token-driven).
struct AppIconButton: View {
    let icon: ImageKey
    var size: CGFloat = 24
    var tint: Color = .iconInk
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            icon.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: size, height: size)
                .foregroundColor(tint)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview("AppIconButton") {
    HStack(spacing: SpacingKey.medium.rawValue) {
        AppIconButton(icon: .heart) {}
        AppIconButton(icon: .shoppingBag, size: 32, tint: .primary) {}
    }
    .padding()
}
