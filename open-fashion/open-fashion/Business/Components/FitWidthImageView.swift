import SwiftUI

/// Full-bleed image whose height is derived from its own aspect ratio and the
/// available width, so one slide always shows exactly one image. Resolves a
/// remote URL first, falls back to a bundled asset.
///
/// The box is always reserved by `placeholderRatio`; the loaded image is
/// fitted inside it. The layout therefore never shifts when the image lands,
/// whatever the real aspect ratio turns out to be.
struct FitWidthImageView: View {
    let asset: String?
    var url: URL?
    /// Width over height, e.g. 375/600 for a 3:5 banner.
    var placeholderRatio: CGFloat = 4 / 3

    @State private var image: UIImage?

    var body: some View {
        Color.clear
            .aspectRatio(placeholderRatio, contentMode: .fit)
            .background {
                AppShimmer()
            }
            .overlay {
                if let image {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(image.size.width / image.size.height, contentMode: .fit)
                }
            }
            .clipped()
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
        url: URL(string: "https://res.cloudinary.com/xqzqlvwv/image/upload/v1790430860/Banner.png"),
        placeholderRatio: 375 / 600
    )
}

#Preview("Local fallback") {
    FitWidthImageView(asset: "productCardigan", url: nil)
}
