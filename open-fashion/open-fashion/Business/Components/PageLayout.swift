import SwiftUI

/// Standard page chrome: AppHeader with an optional back button, then content.
/// The system navigation bar is hidden, so `showsBack` is the visible way back.
struct PageLayout<Content: View>: View {
    var showsBack = false
    var showsFooter = true
    @ViewBuilder let content: Content

    @Environment(\.appNavigation) private var navigation
    @Environment(\.dismiss) private var dismiss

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
            onBack: showsBack ? { dismiss() } : nil,
            onMenu: navigation.openMenu,
            onSearch: navigation.openSearch,
            onBag: navigation.openCart
        )
        .frame(maxWidth: .infinity)
        .background(Color.surfaceBright)
    }
}
