import SwiftUI

/// Collections hero + seasonal feature (375×640).
/// Data comes from `HomeCollectionCatalog` (bundled `homeCollections.json` today,
/// `GET /v1/home-collections` later). Layout per item:
/// - `fullBleed`: full width, no padding, height follows image aspect ratio.
/// - `padded`: 40pt horizontal padding, height follows image aspect ratio.
struct HomeCollectionSection: View {
    @ObservedObject private var catalog = HomeCollectionCatalog.shared

    var body: some View {
        VStack(alignment: .center, spacing: SpacingKey.large.rawValue) {
            Text("Collections")
                .appStyle(.title)
                .foregroundColor(.titleActive)
                .padding(.top, SpacingKey.large.rawValue)
                .padding(.bottom, SpacingKey.small.rawValue)

            ForEach(catalog.items) { item in
                image(for: item)
            }
        }
        .task {
            await catalog.refetch()
        }
    }

    @ViewBuilder
    private func image(for item: HomeCollection) -> some View {
        let imageView = FitWidthImageView(asset: item.imageAsset, url: item.imageURL)
            .overlay(alignment: .bottomLeading) {
                Text(item.title)
                    .appFont(.title)
                    .foregroundColor(.white)
                    .padding(SpacingKey.large.rawValue)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        LinearGradient(
                            colors: [.black.opacity(0.6), .black.opacity(0)],
                            startPoint: .bottom,
                            endPoint: .top
                        )
                    )
            }

        switch item.layout {
        case .padded:
            imageView
                .padding(.horizontal, 40)
        case .fullBleed:
            imageView
        }
    }
}

#Preview("HomeCollectionSection") {
    ScrollView {
        HomeCollectionSection()
    }
    .environment(\.appNavigation, AppNavigation())
}
