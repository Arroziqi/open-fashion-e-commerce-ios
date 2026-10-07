import SwiftUI

/// Brand logo strip between New Arrival and Collections — Figma `849:2397` (375×180).
/// Hairline divider on top only; Collections below gets none.

struct HomeBrandSection: View {

    private let logoURLs: [URL] = [
        "https://res.cloudinary.com/xqzqlvwv/image/upload/v1791280883/Tiffany_Co.png",
        "https://res.cloudinary.com/xqzqlvwv/image/upload/v1791280883/Burberry.png",
        "https://res.cloudinary.com/xqzqlvwv/image/upload/v1791280883/Catier.png",
        "https://res.cloudinary.com/xqzqlvwv/image/upload/v1791280883/Gucci.png",
        "https://res.cloudinary.com/xqzqlvwv/image/upload/v1791280883/Prada.png",
        "https://res.cloudinary.com/xqzqlvwv/image/upload/v1791280883/Boss.png",
    ].compactMap(URL.init(string:))

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            AppDivider()

            logoGrid
                .frame(height: 180)

            AppDivider()
        }
    }

    private var logoGrid: some View {
        let columns = Array(
            repeating: GridItem(
                .flexible(),
                spacing: 40
            ),
            count: 3
        )

        return LazyVGrid(
            columns: columns,
            spacing: 40
        ) {
            ForEach(logoURLs, id: \.self) { url in
                brandCell(url: url)
            }
        }
        .padding(.horizontal, SpacingKey.screenInset.rawValue)
    }
    
    private func brandCell(url: URL) -> some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()

            case .failure:
                Color.surfaceInput

            default:
                Color.surfaceInput
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 48)
    }
}

#Preview("HomeBrandSection") {
    ScrollView {
        HomeBrandSection()
    }
}
