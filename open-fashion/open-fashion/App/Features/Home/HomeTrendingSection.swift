import SwiftUI

/// @Trending tag grid (375×140).
struct HomeTrendingSection: View {
    private let tags = ["Dress", "Cardigan", "Boucle", "Jacket", "Coat", "Knit", "Bag"]

    var body: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            Text("@TRENDING").appStyle(.title)
                .frame(maxWidth: .infinity, alignment: .center)

            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())],
                spacing: SpacingKey.small.rawValue
            ) {
                ForEach(tags, id: \.self) { tag in
                    AppTag(label: tag, style: .border)
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .padding(.horizontal, SpacingKey.large.rawValue)
        .padding(.bottom, SpacingKey.large.rawValue)
    }
}

#Preview("HomeTrendingSection") {
    ScrollView {
        HomeTrendingSection()
    }
}
