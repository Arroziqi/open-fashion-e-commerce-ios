import SwiftUI

struct AppRating: View {
    let score: Double
    var label: String? = nil

    var body: some View {
        HStack(spacing: SpacingKey.xSmall.rawValue) {
            ImageKey.star.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 14, height: 14)
                .foregroundColor(.primary)

            Text(label ?? String(format: "%.1f Ratings", score))
                .font(.custom(AppFont.tenorSans, size: 12))
                .foregroundColor(.labelText)
        }
    }
}

#Preview("AppRating") {
    VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
        AppRating(score: 4.8)
        AppRating(score: 4.8, label: "4.8 · 1.2k reviews")
    }
    .padding()
}