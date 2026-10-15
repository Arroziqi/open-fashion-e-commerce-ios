import SwiftUI

struct AppHeader: View {
    var isMenuOpen: Bool = false
    var onMenu: () -> Void = {}
    var onSearch: () -> Void = {}
    var onBag: () -> Void = {}

    var body: some View {
        ZStack {
            BrandLogo(height: 32)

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

                    AppIconButton(
                        icon: .shoppingBag,
                        action: onBag
                    )
                }
            }
        }
        .padding(.horizontal, SpacingKey.large.rawValue)
        .frame(height: 60)
        .background(Color.surfaceBright)
    }
}

#Preview("Header") {
    VStack {
        AppHeader()
        Spacer()
    }
}
