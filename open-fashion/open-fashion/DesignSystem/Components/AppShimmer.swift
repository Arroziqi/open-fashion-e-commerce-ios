import SwiftUI

/// Sweeping highlight used as a loading placeholder.
struct AppShimmer: View {
    var baseColor: Color = .surfaceInput
    var highlightColor: Color = .white.opacity(0.55)
    var duration: TimeInterval = 1.2

    @State private var phase: CGFloat = 0

    var body: some View {
        GeometryReader { geometry in
            LinearGradient(
                colors: [baseColor, highlightColor, baseColor],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(width: geometry.size.width * 0.6)
            .offset(x: (phase * 2 - 1) * geometry.size.width)
            // Scoped to this view on purpose. `withAnimation` here also caught the
            // page's first layout, and on iOS 18 the whole screen kept moving.
            .animation(.linear(duration: duration).repeatForever(autoreverses: true), value: phase)
        }
        .onAppear { phase = 1 }
        .accessibilityHidden(true)
    }
}

#Preview("AppShimmer") {
    AppShimmer()
        .frame(height: 120)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadiusToken.small.rawValue))
        .padding(SpacingKey.large.rawValue)
}
