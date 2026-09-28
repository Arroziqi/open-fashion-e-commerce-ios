import SwiftUI

/// Video teaser strip (375×176).
struct HomeVideoTeaserSection: View {
    var body: some View {
        ZStack(alignment: .center) {
            Image("productCardigan")
                .resizable()
                .scaledToFill()
                .frame(height: 176)
                .frame(maxWidth: .infinity)
                .clipped()

            Color.black.opacity(0.35)

            ZStack {
                Circle().stroke(Color.white, lineWidth: 1.5)
                    .frame(width: 56, height: 56)
                Image(systemName: "play.fill")
                    .resizable()
                    .frame(width: 18, height: 20)
                    .foregroundColor(.white)
                    .offset(x: 2)
            }
        }
        .frame(height: 176)
    }
}

#Preview("HomeVideoTeaserSection") {
    HomeVideoTeaserSection()
}
