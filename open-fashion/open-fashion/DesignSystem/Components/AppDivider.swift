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
    var thickness: CGFloat = 1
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
        RoundedRectangle(cornerRadius: 1)
            .stroke(color, lineWidth: thickness)
            .background(
                diamondStyle == .filled ? color : Color.clear,
                in: RoundedRectangle(cornerRadius: 1)
            )
            .frame(width: diamondSide, height: diamondSide)
            .rotationEffect(.degrees(45))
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
