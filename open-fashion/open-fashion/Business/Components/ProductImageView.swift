import SwiftUI

/// Image view that resolves either a bundled asset or an async remote URL.
/// Local asset is the fallback; remote URL wins when present (cloud backend).
struct ProductImageView: View {
    let asset: String?
    var url: URL?

    var body: some View {
        Group {
            if let url {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable()
                    case .failure:
                        fallback
                    default:
                        Color.surfaceInput
                    }
                }
            } else {
                fallback
            }
        }
    }

    @ViewBuilder
    private var fallback: some View {
        if let asset, !asset.isEmpty {
            Image(asset).resizable()
        } else {
            Color.surfaceInput
        }
    }
}

#Preview("Local fallback") {
    ProductImageView(asset: "knitRust", url: nil)
        .frame(width: 165, height: 220)
        .clipped()
}