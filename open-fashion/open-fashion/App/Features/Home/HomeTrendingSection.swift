import SwiftUI

/// @Trending tag wrap (flex) — 375×140.
/// Tags come from `TrendingTagCatalog` (bundled `trendingTags.json` today,
/// `GET /v1/trending-tags` later). Pills use `AppTag` `.fill` style: no stroke,
/// surface/input fill, body text. Leading `#` rendered in view.
struct HomeTrendingSection: View {
    @ObservedObject private var catalog = TrendingTagCatalog.shared

    var body: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            AppSectionTitle(title: "@Trending")

            FlowLayout(spacing: SpacingKey.small.rawValue) {
                ForEach(catalog.tags) { tag in
                    AppTag(label: "#\(tag.label)", style: .fill)
                }
            }
        }
        .padding(.horizontal, SpacingKey.large.rawValue)
        .padding(.bottom, SpacingKey.large.rawValue)
        .task {
            await catalog.refetch()
        }
    }
}

#Preview("HomeTrendingSection") {
    ScrollView {
        HomeTrendingSection()
    }
}