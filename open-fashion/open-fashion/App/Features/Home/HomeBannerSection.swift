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
                asset: hero.imageAsset ?? "productHome",
                url: hero.imageURL,
                placeholderRatio: Self.bannerRatio
            )

            AppButton(
                title: hero.cta,
                tone: .glass,
                size: .small
            ) {
                navigation.openCollection()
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
