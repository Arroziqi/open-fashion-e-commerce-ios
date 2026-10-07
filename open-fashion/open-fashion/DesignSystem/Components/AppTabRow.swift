import SwiftUI

/// Horizontally centered tab row. 14pt regular label, capital first letter
/// only. Active tab uses `TabActive` (#212806) with a 4pt primary diamond
/// 1.15pt below the text; inactive tabs use `GrayscalePlaceholder` and keep
/// the diamond slot empty so every tab stays the same height.
struct AppTabRow: View {
    let tabs: [String]
    var selected: String
    var spacing: CGFloat = SpacingKey.xLarge.rawValue
    var indicatorSpacing: CGFloat = 1.15
    var onSelect: (String) -> Void = { _ in }

    var body: some View {
        HStack(spacing: spacing) {
            ForEach(tabs, id: \.self) { tab in
                Button {
                    onSelect(tab)
                } label: {
                    tabItem(tab)
                }
                .buttonStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private func tabItem(_ tab: String) -> some View {
        let isActive = tab == selected
        return VStack(spacing: indicatorSpacing) {
            Text(Self.capitalizedFirst(tab))
                .appFont(.bodyMedium)
                .foregroundColor(isActive ? .tabActive : .placeholderText)
            AppDiamond(side: 4, color: .primary, fillOpacity: 1)
                .opacity(isActive ? 1 : 0)
        }
    }
    
    private static func capitalizedFirst(_ text: String) -> String {
        guard let first = text.first else { return text }
        return first.uppercased() + text.dropFirst()
    }
}

#Preview("AppTabRow") {
    VStack(spacing: SpacingKey.xxLarge.rawValue) {
        AppTabRow(tabs: ["All", "Apparel", "Dress", "Tshirt", "Bag"], selected: "All")
        AppTabRow(tabs: ["All", "Apparel", "Dress"], selected: "Dress")
    }
    .padding(.vertical, SpacingKey.large.rawValue)
    .background(Color.background)
}
