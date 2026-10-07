import SwiftUI

/// Home page — Figma `418:616` (375×4600).
/// Sections live in `App/Features/Home`, one file each.
struct HomeView: View {
    var body: some View {
        PageLayout(showsFooter: true) {
            ScrollView {
                VStack(spacing: 27) {
                    HomeBannerSection()
                    HomeNewArrivalSection()
                    HomeBrandSection()
                    HomeCollectionSection()
                    HomeVideoTeaserSection()
                    HomeJustForYouSection()
                    HomeTrendingSection()
                    HomeOpenFashionSection()
                    HomeFollowUsSection()
                }
            }
        }
    }
}

#Preview("Home") {
    NavigationStack {
        HomeView()
    }
    .environment(\.appNavigation, AppNavigation())
}
