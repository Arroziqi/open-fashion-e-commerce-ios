import SwiftUI

/// Brand promise blurb + feature grid (375×465).
struct HomeOpenFashionSection: View {
    private let features = [
        "Fast shipping. Free on orders over $50.",
        "Sustainable process from start to finish.",
        "Unique designs and high-quality materials.",
        "Easy returns within 30 days."
    ]

    var body: some View {
        VStack(spacing: 0) {
            Text("Making a luxurious lifestyle accessible to all")
                .appStyle(.subTitle)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 38)
                .padding(.top, SpacingKey.xLarge.rawValue)
                .padding(.bottom, SpacingKey.large.rawValue)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 0) {
                ForEach(features, id: \.self) { text in
                    featureItem(text)
                }
            }
        }
        .padding(.bottom, SpacingKey.xLarge.rawValue)
    }

    private func featureItem(_ text: String) -> some View {
        VStack(alignment: .leading, spacing: SpacingKey.small.rawValue) {
            ImageKey.tag.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 20, height: 20)
                .foregroundColor(.primary)
            Text(text)
                .appFont(.bodySmall)
                .foregroundColor(.labelText)
                .lineLimit(3)
        }
        .frame(width: 130, alignment: .leading)
        .padding()
    }
}

#Preview("HomeOpenFashionSection") {
    ScrollView {
        HomeOpenFashionSection()
    }
}
