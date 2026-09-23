import SwiftUI

struct BrandLogo: View {
    var height: CGFloat = 32

    var body: some View {
        ImageKey.logo.image
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .frame(height: height)
            .foregroundColor(.iconInk)
    }
}

#Preview("Brand logo") {
    BrandLogo()
        .padding()
}