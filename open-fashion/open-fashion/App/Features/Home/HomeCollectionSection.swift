import SwiftUI

/// Collections hero + seasonal feature (375×640).
/// Data comes from `HomeCollectionCatalog` (bundled `homeCollections.json` today,
/// `GET /v1/home-collections` later). Layout per item:
/// - `fullBleed`: full width, no padding, height follows image aspect ratio.
/// - `padded`: 40pt horizontal padding, height follows image aspect ratio.
struct HomeCollectionSection: View {
    @Environment(\.appNavigation) private var navigation

    @ObservedObject private var catalog = HomeCollectionCatalog.shared

    var body: some View {
        VStack(alignment: .center, spacing: SpacingKey.large.rawValue) {
            Text("Collections")
                .appStyle(.title)
                .foregroundColor(.titleActive)
                .padding(.top, SpacingKey.large.rawValue)
                .padding(.bottom, SpacingKey.small.rawValue)

            ForEach(catalog.items) { item in
                cell(item)
            }
        }
        .task {
            await catalog.refetch()
        }
    }

    private func cell(_ item: HomeCollection) -> some View {
        Button(action: navigation.openCollection) {
            image(for: item)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(item.title)
    }

    @ViewBuilder
    private func image(for item: HomeCollection) -> some View {
        let imageView = FitWidthImageView(asset: nil, url: item.imageURL)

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
