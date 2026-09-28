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
        .toolbar(.hidden, for: .navigationBar)
    }

    private var header: some View {
        ZStack(alignment: .leading) {
            AppHeader(onMenu: navigation.openMenu, onSearch: navigation.openSearch, onBag: navigation.openCart)
                .frame(maxWidth: .infinity)

            if showsBack {
                Button {
                    onBack?()
                } label: {
                    ImageKey.backward.image
                        .renderingMode(.template)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 24, height: 24)
                        .foregroundColor(.iconInk)
                }
                .padding(.leading, SpacingKey.large.rawValue)
            }
        }
        .background(Color.surfaceBright)
    }
}
