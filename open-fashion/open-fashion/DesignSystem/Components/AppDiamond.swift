import SwiftUI

/// The diamond motif: a square rotated 45°. `fillOpacity` 0 is outline-only,
/// 1 is solid — every diamond on the site is built from this.
struct AppDiamond: View {
    var side: CGFloat = 8
    var color: Color = .labelText
    var fillOpacity: Double = 0
    var lineWidth: CGFloat = 1
    var cornerRadius: CGFloat = 0

    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(color.opacity(fillOpacity))
            .frame(width: side, height: side)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(color, lineWidth: lineWidth)
            )
            .rotationEffect(.degrees(45))
    }
}

#Preview("AppDiamond") {
    HStack(spacing: SpacingKey.xLarge.rawValue) {
        AppDiamond(side: 8, color: .labelText)
        AppDiamond(side: 8, color: .labelText, fillOpacity: 1)
        AppDiamond(side: 4, color: .primary, fillOpacity: 1)
    }
    .padding(SpacingKey.large.rawValue)
}
