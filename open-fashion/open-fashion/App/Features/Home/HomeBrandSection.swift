import SwiftUI

/// Brand logo strip between New Arrival and Collections — Figma `849:2397` (375×180).
/// Hairline divider on top only; Collections below gets none.
/// Data comes from `BrandCatalog` (bundled `brands.json` today, `GET /v1/brands` later).

struct HomeBrandSection: View {

    @ObservedObject private var catalog = BrandCatalog.shared

    private var brands: [Brand] { catalog.brands }

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            AppDivider()

            logoGrid
                .frame(height: 180)

            AppDivider()
        }
        .task {
            await catalog.refetch()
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
            ForEach(brands) { brand in
                brandCell(brand: brand)
            }
        }
        .padding(.horizontal, SpacingKey.screenInset.rawValue)
    }

    private func brandCell(brand: Brand) -> some View {
        AsyncImage(url: brand.logoURL) { phase in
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
        .frame(height: SpacingKey.xxxLarge.rawValue)
        .accessibilityLabel(brand.name)
    }
}

#Preview("HomeBrandSection") {
    ScrollView {
        HomeBrandSection()
    }
}
