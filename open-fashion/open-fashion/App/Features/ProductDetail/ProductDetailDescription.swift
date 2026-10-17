import SwiftUI

// MARK: - Description blocks + shared section heading

extension ProductDetailView {
    var descriptionSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionHeading("Description")

            VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                ForEach(descriptionBlocks) { block in
                    VStack(alignment: .leading, spacing: SpacingKey.small.rawValue) {
                        Text(block.title)
                            .appFont(.subTitle)
                            .foregroundColor(.titleActive)
                        Text(block.body)
                            .appFont(.bodyMedium)
                            .foregroundColor(.labelText)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
        .padding(.horizontal, SpacingKey.screenInset.rawValue)
    }

    var descriptionBlocks: [ProductDescription] {
        if !product.descriptions.isEmpty {
            return product.descriptions
        }
        if let description = product.description, !description.isEmpty {
            return [ProductDescription(title: "Description", body: description)]
        }
        return []
    }

    func sectionHeading(_ title: String) -> some View {
        Text(title)
            .appFont(.title)
            .foregroundColor(.titleActive)
    }
}
