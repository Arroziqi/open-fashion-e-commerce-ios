import SwiftUI

struct BlogPostView: View {
    let post: Post

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            ScrollView {
                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: SpacingKey.xLarge.rawValue) {
                        Image(post.image)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 320)
                            .frame(maxWidth: .infinity)
                            .clipped()
                            .background(Color.surfaceInput)

                        VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
                            Text(post.date).appFont(.label).foregroundColor(.labelText)
                            Text(post.title)
                                .appFont(.title)
                        }

                        Divider()

                        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                            ForEach(Array(post.paragraphs.enumerated()), id: \.offset) { _, paragraph in
                                Text(paragraph)
                                    .appFont(.bodyMedium)
                                    .foregroundColor(.bodyText)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }

                        shareRow

                        postMeta
                    }
                    .padding(.vertical, SpacingKey.xLarge.rawValue)
                    .padding(.horizontal, SpacingKey.screenInset.rawValue)

                    AppFooter()
                }
            }
        }
    }

    private var shareRow: some View {
        HStack(spacing: SpacingKey.large.rawValue) {
            Spacer()
            shareIcon(.heart)
            shareIcon(.forwardArrow)
            shareIcon(.exportIcon)
        }
    }

    private var postMeta: some View {
        VStack(alignment: .leading, spacing: SpacingKey.small.rawValue) {
            Text("Posted by OpenFashion | \(post.uploadLabel)")
                .appFont(.bodyMedium)
                .foregroundColor(.labelText)

            Text(hashtags)
                .appFont(.bodyMedium)
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var hashtags: String {
        var tags = ["Fashion", "Tips"]
        if let tag = post.tag { tags.insert(tag, at: 0) }
        return tags.map { "#\($0)" }.joined(separator: " ")
    }

    private func shareIcon(_ icon: ImageKey) -> some View {
        Button {
        } label: {
            iconView(icon)
        }
        .buttonStyle(.plain)
    }

    private func iconView(_ icon: ImageKey) -> some View {
        icon.image
            .renderingMode(.template)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 24, height: 24)
            .foregroundColor(.iconInk)
    }

    private func back() {}
}

#Preview("Blog post") {
    NavigationStack {
        BlogPostView(post: BlogCatalog.shared.posts[0])
    }
    .environment(\.appNavigation, AppNavigation())
}
