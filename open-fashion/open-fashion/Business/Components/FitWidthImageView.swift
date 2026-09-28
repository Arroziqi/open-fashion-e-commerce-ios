import SwiftUI

/// Full-bleed image whose height is derived from its own aspect ratio and the
/// available width, so one slide always shows exactly one image. Resolves a
/// remote URL first, falls back to a bundled asset.
struct FitWidthImageView: View {
    let asset: String?
    var url: URL?
    var placeholderRatio: CGFloat = 4 / 3

    @State private var image: UIImage?

    var body: some View {
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(image.size.width / image.size.height, contentMode: .fit)
            } else {
                Color.surfaceInput
                    .aspectRatio(placeholderRatio, contentMode: .fit)
            }
        }
        .frame(maxWidth: .infinity)
        .task(id: url) {
            image = await Self.resolve(asset: asset, url: url)
        }
    }

    private static func resolve(asset: String?, url: URL?) async -> UIImage? {
        if let url, let (data, _) = try? await URLSession.shared.data(from: url),
           let remote = UIImage(data: data) {
            return remote
        }
        if let asset, !asset.isEmpty {
            return UIImage(named: asset)
        }
        return nil
    }
}

#Preview("Remote") {
    FitWidthImageView(
        asset: nil,
        url: URL(string: "https://res.cloudinary.com/xqzqlvwv/image/upload/v1790430860/Banner.png")
    )
}

#Preview("Local fallback") {
    FitWidthImageView(asset: "productCardigan", url: nil)
}
