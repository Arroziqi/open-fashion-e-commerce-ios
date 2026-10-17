import SwiftUI

struct PostCard: View {
    enum Mode {
        case large        // Big hero image with overlaid title + bookmark
        case detail       // Compact row: image left, title/summary right
    }

    let post: Post
    var mode: Mode = .large
    var onSelect: (() -> Void)? = nil

    var body: some View {
        switch mode {
        case .large: largeContent
        case .detail: detailContent
        }
    }

    // MARK: - Large

    private var largeContent: some View {
        VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
            ZStack(alignment: .topTrailing) {
                Button {
                    onSelect?()
                } label: {
                    Image(post.image)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity)
                        .frame(height: 200)
                        .clipped()
                        .contentShape(Rectangle())
                        .background(Color.surfaceInput)
                        .overlay(alignment: .bottom) {
                            LinearGradient(
                                colors: [.black, .black.opacity(0)],
                                startPoint: .bottom,
                                endPoint: .top
                            )
                            .frame(height: 160)
                        }
                        .overlay(alignment: .bottomLeading) {
                            Text(post.title)
                                .appFont(.subTitleLarge)
                                .foregroundColor(.white)
                                .multilineTextAlignment(.leading)
                                .padding(SpacingKey.large.rawValue)
                        }
                }
                .buttonStyle(.plain)

                AppFavoriteButton(
                    id: post.id,
                    size: 16,
                    showsBackground: false,
                    inactiveIcon: .bookmark,
                    activeIcon: .bookmarkFilled,
                    inactiveColor: .white
                )
                .padding(SpacingKey.medium.rawValue)
            }

            HStack {
                tagPill
                Spacer()
                Text(post.uploadLabel)
                    .appFont(.bodySmall)
                    .foregroundColor(.placeholderText)
            }
        }
    }

    // MARK: - Detail

    private var detailContent: some View {
        Button {
            onSelect?()
        } label: {
            HStack(alignment: .top, spacing: SpacingKey.medium.rawValue) {
                Image(post.image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 120, height: 155)
                    .clipped()
                    .contentShape(Rectangle())
                    .background(Color.surfaceInput)

                VStack(alignment: .leading, spacing: SpacingKey.small.rawValue) {
                    Text(post.title)
                        .appFont(.subTitleLarge)
                        .foregroundColor(.titleActive)
                        .lineLimit(3)
                        .multilineTextAlignment(.leading)

                    Text(post.excerpt)
                        .appFont(.bodySmall)
                        .foregroundColor(.labelText)
                        .lineLimit(3)
                        .multilineTextAlignment(.leading)

                    Spacer(minLength: 0)

                    Text(post.uploadLabel)
                        .appFont(.bodySmall)
                        .foregroundColor(.placeholderText)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Parts

    @ViewBuilder
    private var tagPill: some View {
        if let tag = post.tag {
            Text(tag)
                .appFont(.bodySmall)
                .foregroundColor(.placeholderText)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .overlay(Capsule().stroke(Color.borderLine, lineWidth: 1))
        }
    }
}

#Preview("Post large") {
    ScrollView {
        PostCard(post: BlogCatalog.shared.posts[0], mode: .large)
            .padding()
    }
}

#Preview("Post detail") {
    PostCard(post: BlogCatalog.shared.posts[0], mode: .detail)
        .padding()
}
