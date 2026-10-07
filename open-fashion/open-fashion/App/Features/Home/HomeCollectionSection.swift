import SwiftUI

/// Collections hero + seasonal feature (375×640).
struct HomeCollectionSection: View {
    @Environment(\.appNavigation) private var navigation

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            Text("Collections")
                .appStyle(.title)
                .foregroundColor(.titleActive)
                .padding(.top, SpacingKey.large.rawValue)
                .padding(.bottom, SpacingKey.large.rawValue)

            hero
            feature
        }
    }

    private var hero: some View {
        Button(action: navigation.openCollection) {
            Image("productMohan")
                .resizable()
                .scaledToFill()
                .frame(height: 240)
                .frame(maxWidth: .infinity)
                .clipped()
        }
        .buttonStyle(.plain)
    }

    private var feature: some View {
        ZStack(alignment: .bottomLeading) {
            Image("productBoucle")
                .resizable()
                .scaledToFill()
                .frame(width: 260, height: 296)
                .frame(maxWidth: .infinity, alignment: .center)
                .clipped()

            LinearGradient(
                colors: [.black.opacity(0.45), .clear],
                startPoint: .bottom, endPoint: .top
            )

            VStack(alignment: .center, spacing: 2) {
                Text("AUTUMN").appStyle(.subTitleLarge)
                Text("Collection").appStyle(.subTitle)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.bottom, SpacingKey.large.rawValue)
        }
        .frame(height: 296)
        .padding(.top, SpacingKey.large.rawValue)
    }
}

#Preview("HomeCollectionSection") {
    ScrollView {
        HomeCollectionSection()
    }
    .environment(\.appNavigation, AppNavigation())
}
