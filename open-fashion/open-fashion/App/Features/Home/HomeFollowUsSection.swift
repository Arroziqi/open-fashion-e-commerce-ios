import SwiftUI

/// Follow Us social grid + footer info (375×460+).
/// Title → IG icon → 2x2 grayscale tile grid with username overlay →
/// social icon row → divider → contact → menu → copyright bar.
struct HomeFollowUsSection: View {
    @ObservedObject private var catalog = SocialTileCatalog.shared

    private let contactLines = ["support@openui.design", "+60 825 876", "08:00 - 22:00 - Everyday"]
    private let links = ["About", "Contact", "Blog"]

    var body: some View {
        VStack(spacing: 0) {
            Text("Follow Us")
                .appStyle(.title)
                .foregroundColor(.titleActive)
                .padding(.top, SpacingKey.xLarge.rawValue)
                .padding(.bottom, SpacingKey.large.rawValue)

            appIcon(.instagram, size: 24)
                .padding(.bottom, SpacingKey.large.rawValue)

            tileGrid
                .padding(.horizontal, SpacingKey.screenInset.rawValue)

            socialIconRow
                .padding(.top, SpacingKey.xLarge.rawValue)
                .padding(.bottom, SpacingKey.xLarge.rawValue)

            AppDivider()
                .padding(.horizontal, SpacingKey.screenInset.rawValue)

            contactBlock
                .padding(.top, SpacingKey.xLarge.rawValue)

            menuRow
                .padding(.top, SpacingKey.xLarge.rawValue)
                .padding(.bottom, SpacingKey.xLarge.rawValue)

            copyrightBar
        }
    }

    // MARK: - Tiles

    private var tileGrid: some View {
        LazyVGrid(
            columns: Array(
                repeating: GridItem(.flexible(), spacing: 14),
                count: 2
            ),
            spacing: 14
        ) {
            ForEach(catalog.tiles) { tile in
                socialTile(tile)
            }
        }
        .task {
            await catalog.refetch()
        }
    }

    private func socialTile(_ tile: SocialTile) -> some View {
        ZStack(alignment: .bottom) {
            AsyncImage(url: tile.imageURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .saturation(0)
                        .aspectRatio(1, contentMode: .fit)
                        .clipped()

                case .failure:
                    Color.surfaceInput
                        .aspectRatio(1, contentMode: .fit)

                default:
                    Color.surfaceInput
                        .aspectRatio(1, contentMode: .fit)
                }
            }

            VStack(spacing: 0) {
                Spacer()

                LinearGradient(
                    colors: [.black, .black.opacity(0)],
                    startPoint: .bottom,
                    endPoint: .top
                )
                .frame(height: 39)
                .overlay(alignment: .leading) {
                    Text(tile.username)
                        .appFont(.bodyMedium)
                        .foregroundColor(.white)
                        .padding(.leading, 9)
                }
            }
        }
        .clipped()
    }

    // MARK: - Social icons

    private var socialIconRow: some View {
        HStack(spacing: 45) {
            appIcon(.x, size: 24)
            appIcon(.instagram, size: 24)
            appIcon(.youtube, size: 24)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 40)
    }

    // MARK: - Contact / menu / copyright

    private var contactBlock: some View {
        VStack(spacing: SpacingKey.medium.rawValue) {
            ForEach(contactLines, id: \.self) { line in
                Text(line)
                    .appFont(.bodyLarge)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.bodyText)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private var menuRow: some View {
        HStack(spacing: 45) {
            ForEach(links, id: \.self) { link in
                Text(link)
                    .appFont(.buttonTitle)
                    .foregroundColor(.titleActive)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private var copyrightBar: some View {
        Text(" Copyright© OpenUI All Rights Reserved. ")
            .appFont(.label)
            .foregroundColor(.labelText)
            .frame(maxWidth: .infinity)
            .frame(height: 45.25)
            .background(Color(hex: "C4C4C4"))
    }
}

#Preview("HomeFollowUsSection") {
    ScrollView {
        HomeFollowUsSection()
    }
}
