import SwiftUI

struct AppHeader: View {
    var isMenuOpen: Bool = false
    var onMenu: () -> Void = {}
    var onSearch: () -> Void = {}
    var onBag: () -> Void = {}

    @Environment(\.appNavigation) private var navigation
    @ObservedObject private var cart = CartStore.shared

    var body: some View {
        ZStack {
            Button(action: navigation.goHome) {
                BrandLogo(height: 32)
            }
            .buttonStyle(.plain)

            HStack {
                AppIconButton(
                    icon: isMenuOpen ? .close : .menu,
                    action: onMenu
                )

                Spacer()

                HStack(spacing: SpacingKey.large.rawValue) {
                    AppIconButton(
                        icon: .search,
                        action: onSearch
                    )

                    bagButton
                }
            }
        }
        .padding(.horizontal, SpacingKey.large.rawValue)
        .frame(height: 60)
        .background(Color.surfaceBright)
    }

    private var bagButton: some View {
        Button(action: onBag) {
            ImageKey.shoppingBag.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(.iconInk)
                .overlay(alignment: .topTrailing) {
                    if cart.count > 0 {
                        Text("\(cart.count)")
                            .font(.custom(AppFont.tenorSans, size: 10))
                            .foregroundColor(.buttonText)
                            .frame(minWidth: 16, minHeight: 16)
                            .background(Color.primary)
                            .clipShape(Circle())
                            .offset(x: 8, y: -8)
                    }
                }
        }
        .buttonStyle(.plain)
    }
}

#Preview("Header") {
    VStack {
        AppHeader()
        Spacer()
    }
}
