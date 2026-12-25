import SwiftUI

/// Home hero banner — auto-advancing carousel of `Hero` slides.

struct HomeBannerSection: View {
    @Environment(\.appNavigation) private var navigation

    private var heroes: [Hero] {
        HeroCatalog.shared.heroes
    }

    var body: some View {
        AppCarousel(pages: heroes, interval: 5) { hero in
            slide(hero)
        }
        .frame(maxWidth: .infinity)
    }

    private func slide(_ hero: Hero) -> some View {
        ZStack(alignment: .bottom) {
            FitWidthImageView(
                asset: hero.imageAsset ?? "heroField",
                url: hero.imageURL,
                placeholderRatio: Self.bannerRatio
            )

            LinearGradient(
                colors: [.black.opacity(0.45), .black.opacity(0)],
                startPoint: .bottom,
                endPoint: .center
            )

            Text(hero.title)
                .appFont(.heroAlt)
                .foregroundColor(.white)
                .multilineTextAlignment(.leading)
                .minimumScaleFactor(0.7)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, SpacingKey.xLarge.rawValue)
                .padding(.bottom, 116)

            AppButton(
                title: hero.cta,
                tone: .glass,
                size: .small
            ) {
                navigation.openCategory()
            }
            .padding(.bottom, 47)
        }
    }

    /// Figma banner is 375×600 and both remote slides are 1500×2400, so the
    /// placeholder reserves exactly the box the image will fill.
    private static let bannerRatio: CGFloat = 375 / 600
}

#Preview("HomeBannerSection - iPhone 16 Pro") {
    HomeBannerSection()
        .environment(\.appNavigation, AppNavigation())
}
