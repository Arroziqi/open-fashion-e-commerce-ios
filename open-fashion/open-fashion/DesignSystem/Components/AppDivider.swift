import SwiftUI

/// Horizontal rule with a diamond buckle in the middle, like a belt.
/// 125pt wide, GrayscaleLabel, hairline thickness.
struct AppDivider: View {
    enum DiamondStyle {
        case filled
        case outline
    }

    var width: CGFloat = 125
    var color: Color = .labelText
    var thickness: CGFloat = 0.5
    var diamondSide: CGFloat = 8
    var diamondStyle: DiamondStyle = .outline

    var body: some View {
        HStack(spacing: 0) {
            line
            diamond
            line
        }
        .frame(width: width)
    }

    private var line: some View {
        Rectangle()
            .fill(color)
            .frame(height: thickness)
            .frame(maxWidth: .infinity)
    }

    private var diamond: some View {
        AppDiamond(
            side: diamondSide,
            color: color,
            fillOpacity: diamondStyle == .filled ? 1 : 0,
            lineWidth: thickness
        )
    }
}

#Preview("AppDivider") {
    VStack(spacing: SpacingKey.xLarge.rawValue) {
        AppDivider()
        AppDivider(diamondStyle: .filled)
        AppDivider(width: 200, color: .primary)
    }
    .padding(SpacingKey.large.rawValue)
}
