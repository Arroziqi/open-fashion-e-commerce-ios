import SwiftUI

struct PostCard: View {
    enum Mode {
        case list         // Figma Blog_List view `742:1567`
        case grid         // Figma Blog_Grid view `746:1856`
    }

    let post: Post
    var mode: Mode = .list
    var onSelect: (() -> Void)? = nil

    var body: some View {
        Button {
            onSelect?()
        } label: {
            switch mode {
            case .list: listContent
            case .grid: gridContent
            }
        }
        .buttonStyle(.plain)
    }

    private var listContent: some View {
        HStack(alignment: .top, spacing: SpacingKey.medium.rawValue) {
            postImage
                .frame(width: 140, height: 180)

            VStack(alignment: .leading, spacing: SpacingKey.small.rawValue) {
                Text(post.date).appFont(.label).foregroundColor(.labelText)
                Text(post.title)
                    .appFont(.subTitleLarge)
                    .foregroundColor(.titleActive)
                    .multilineTextAlignment(.leading)
                    .lineLimit(3)
                Text(post.excerpt)
                    .appFont(.bodySmall)
                    .foregroundColor(.labelText)
                    .lineLimit(3)
                    .multilineTextAlignment(.leading)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var gridContent: some View {
        VStack(alignment: .leading, spacing: SpacingKey.small.rawValue) {
            postImage
                .frame(height: 164)
                .frame(maxWidth: .infinity)

            Text(post.date).appFont(.label).foregroundColor(.labelText)
            Text(post.title)
                .appFont(.subTitleLarge)
                .foregroundColor(.titleActive)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
        }
    }

    private var postImage: some View {
        Image(post.image)
            .resizable()
            .scaledToFill()
            .clipped()
            .background(Color.surfaceInput)
    }
}

#Preview("Post list") {
    VStack {
        PostCard(post: BlogCatalog.shared.posts[0], mode: .list)
        Divider()
    }
    .padding()
}

#Preview("Post grid") {
    PostCard(post: BlogCatalog.shared.posts[0], mode: .grid)
        .padding()
        .frame(width: 300)
}