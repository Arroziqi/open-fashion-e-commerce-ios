import SwiftUI

struct AppHeader: View {
    var onMenu: () -> Void = {}
    var onSearch: () -> Void = {}
    var onBag: () -> Void = {}

    var body: some View {
        HStack {
            iconButton(.menu, action: onMenu)
            Spacer()
            BrandLogo(height: 32)
            Spacer()
            HStack(spacing: SpacingKey.large.rawValue) {
                iconButton(.search, action: onSearch)
                iconButton(.shoppingBag, action: onBag)
            }
        }
        .padding(.horizontal, SpacingKey.large.rawValue)
        .frame(height: 60)
        .background(Color.surfaceBright)
    }

    private func iconButton(_ key: ImageKey, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            key.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(.iconInk)
        }
    }
}

#Preview("Header") {
    VStack {
        AppHeader()
        Spacer()
    }
}