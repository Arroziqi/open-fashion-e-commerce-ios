import SwiftUI

/// Follow Us social grid (375×460).
struct HomeFollowUsSection: View {
    private let tiles = ["productHome", "productMohan", "productBoucle", "productCardigan"]

    var body: some View {
        VStack(spacing: SpacingKey.large.rawValue) {
            Text("FOLLOW US").appStyle(.title)
                .frame(maxWidth: .infinity, alignment: .center)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 0) {
                ForEach(tiles, id: \.self) { asset in
                    socialTile(asset)
                }
            }
        }
        .padding(.vertical, SpacingKey.xLarge.rawValue)
    }

    private func socialTile(_ asset: String) -> some View {
        Image(asset)
            .resizable()
            .scaledToFill()
            .frame(width: 164, height: 164)
            .frame(maxWidth: .infinity)
            .clipped()
    }
}

#Preview("HomeFollowUsSection") {
    ScrollView {
        HomeFollowUsSection()
    }
}
