import SwiftUI

/// Standard page chrome: optional back button + AppHeader, content, optional Footer.
struct PageLayout<Content: View>: View {
    var showsBack = false
    var onBack: (() -> Void)? = nil
    var showsFooter = true
    @ViewBuilder let content: Content

    @Environment(\.appNavigation) private var navigation

    var body: some View {
        VStack(spacing: 0) {
            header
            content
//            if showsFooter {
//                AppFooter()
//            }
        }
        .background(Color.background)
        .ignoresSafeArea(edges: .bottom)
        .toolbar(.hidden, for: .navigationBar)
    }

    private var header: some View {
        AppHeader(
            isMenuOpen: navigation.isMenuOpen,
            onMenu: navigation.openMenu,
            onSearch: navigation.openSearch,
            onBag: navigation.openCart
        )
        .frame(maxWidth: .infinity)
        .background(Color.surfaceBright)
    }
}
