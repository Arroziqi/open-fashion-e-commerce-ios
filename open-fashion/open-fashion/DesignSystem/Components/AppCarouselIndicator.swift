import SwiftUI

/// Diamond page dots: a rectangle rotated 45°. Active is filled with
/// off-white 50% plus a stroke, inactive is stroke only. 8pt gaps,
/// horizontally centered, 13pt top / 18pt bottom padding.
struct AppCarouselIndicator: View {
    let count: Int
    let current: Int
    var spacing: CGFloat = 8
    var onSelect: (Int) -> Void = { _ in }

    private let side: CGFloat = 8
    private let cornerRadius: CGFloat = 1

    var body: some View {
        HStack(spacing: spacing) {
            ForEach(0..<max(count, 0), id: \.self) { index in
                Button {
                    onSelect(index)
                } label: {
                    marker(at: index)
                }
                .buttonStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 13)
        .padding(.bottom, 18)
    }

    private func marker(at index: Int) -> some View {
        let isActive = index == current
        return RoundedRectangle(cornerRadius: cornerRadius)
            .fill(isActive ? Color.surfaceBright.opacity(0.5) : Color.clear)
            .frame(width: side, height: side)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Color.surfaceBright, lineWidth: 1)
            )
            .rotationEffect(.degrees(45))
    }
}

#Preview("AppCarouselIndicator") {
    VStack(spacing: SpacingKey.xLarge.rawValue) {
        AppCarouselIndicator(count: 4, current: 1)
        AppCarouselIndicator(count: 3, current: 0)
    }
    .padding(.vertical, SpacingKey.large.rawValue)
    .background(Color.primary.opacity(0.6))
}
