import SwiftUI

/// Brand promise blurb + feature grid (375×465).
/// Logo + short blurb + divider + 2x2 grid with remote icons.
struct HomeOpenFashionSection: View {
    @ObservedObject private var catalog = OpenFashionFeatureCatalog.shared

    var body: some View {
        VStack(spacing: 0) {
            ImageKey.logo.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(height: 40)
                .foregroundColor(.titleActive)
                .padding(.top, SpacingKey.xLarge.rawValue)

            Text("Making a luxurious lifestyle accessible for a generous group of women is our daily drive.")
                .appFont(.bodyMedium)
                .foregroundColor(.labelText)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 240)
                .padding(.top, SpacingKey.large.rawValue)
                .padding(.bottom, SpacingKey.large.rawValue)

            AppDivider()
                .padding(.horizontal, SpacingKey.screenInset.rawValue)

            LazyVGrid(
                columns: [GridItem(.flexible(), spacing: SpacingKey.small.rawValue), GridItem(.flexible(), spacing: SpacingKey.small.rawValue)],
                spacing: SpacingKey.large.rawValue
            ) {
                ForEach(catalog.features) { item in
                    featureItem(item)
                }
            }
            .padding(.top, SpacingKey.xLarge.rawValue)
            .padding(.horizontal, SpacingKey.screenInset.rawValue)

            AppDivider()
                .padding(.top, SpacingKey.xxLarge.rawValue)
        }
        .padding(.bottom, SpacingKey.xLarge.rawValue)
        .background(Color.surfaceInput)
        .task {
            await catalog.refetch()
        }
    }

    private func featureItem(_ item: OpenFashionFeature) -> some View {
        VStack(alignment: .center, spacing: SpacingKey.small.rawValue) {
            if let url = item.iconURL {
                AsyncImage(url: url) { image in
                    image.resizable().aspectRatio(contentMode: .fit)
                } placeholder: {
                    Color.clear
                }
                .frame(width: 50, height: 50)
            } else if let icon = item.iconAsset.flatMap(ImageKey.init(rawValue:)) {
                appIcon(icon, size: 32, tint: .labelText)
                    .frame(width: 50, height: 50)
            }

            Text(item.text)
                .appFont(.bodySmall)
                .foregroundColor(.labelText)
                .multilineTextAlignment(.center)
                .lineLimit(3)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview("HomeOpenFashionSection") {
    ScrollView {
        HomeOpenFashionSection()
    }
}
