import SwiftUI

// MARK: - Image slideshow

private struct ProductSlide: Identifiable {
    let id: Int
    let asset: String
}

extension ProductDetailView {
    var imageCarousel: some View {
        AppCarousel(pages: product.images.enumerated().map { ProductSlide(id: $0.offset, asset: $0.element) }) {
            slide in
            galleryImage(slide.asset)
        }
        .background(Color.surfaceInput)
    }

    func galleryImage(_ value: String) -> some View {
        ProductImageView(
            asset: Product.bundledImageAsset(value),
            url: Product.remoteImageURL(value)
        )
        .scaledToFill()
        .frame(maxWidth: .infinity)
        .clipped()
        .background(Color.surfaceInput)
    }
}
