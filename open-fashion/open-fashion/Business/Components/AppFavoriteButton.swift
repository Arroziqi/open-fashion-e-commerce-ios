import SwiftUI

/// Reusable favorite/bookmark toggle. Shared store keeps state consistent
/// everywhere the same id appears. Active state fills with `primary`.
struct AppFavoriteButton: View {
    let id: String
    var size: CGFloat = 16
    var showsBackground: Bool = true
    var inactiveIcon: ImageKey = .heart
    var activeIcon: ImageKey = .heartFilled
    var inactiveColor: Color = .iconInk
    var activeColor: Color = .primary
    var onToggle: (() -> Void)? = nil

    @ObservedObject private var favorites = FavoritesStore.shared

    var body: some View {
        let isActive = favorites.contains(id)
        return Button {
            favorites.toggle(id)
            onToggle?()
        } label: {
            (isActive ? activeIcon : inactiveIcon).image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: size, height: size)
                .foregroundColor(isActive ? activeColor : inactiveColor)
                .padding(showsBackground ? 4 : 0)
                .background(showsBackground ? Color.surface.opacity(0.7) : Color.clear)
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }
}

#Preview("Favorite button") {
    HStack(spacing: SpacingKey.large.rawValue) {
        AppFavoriteButton(id: "preview-a", size: 16)
        AppFavoriteButton(id: "preview-b", size: 20)
    }
    .padding()
}
