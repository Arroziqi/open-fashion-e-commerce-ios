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

            AsyncImage(url: URL(string: "https://res.cloudinary.com/xqzqlvwv/image/upload/v1791443005/lub9qawh6i4itfgev6yl.png")) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 66.52, height: 39.56)
                case .failure:
                    Color.clear.frame(width: 66.52, height: 39.56)
                default:
                    Color.clear.frame(width: 66.52, height: 39.56)
                }
            }
            .padding(.top, SpacingKey.xxLarge.rawValue)        }
        .padding(.bottom, SpacingKey.xLarge.rawValue)
        .background(Color(hex: "F2F2F2"))
        .task {
            await catalog.refetch()
        }
    }

    private func featureItem(_ item: OpenFashionFeature) -> some View {
        VStack(alignment: .center, spacing: SpacingKey.small.rawValue) {
            AsyncImage(url: item.iconURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 50)

                case .failure:
                    Color.clear.frame(width: 50, height: 50)

                default:
                    Color.clear.frame(width: 50, height: 50)
                }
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
