import SwiftUI

struct BlogPostView: View {
    let post: Post

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: true) {
            ScrollView {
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

                    Text(post.body)
                        .appFont(.bodyLarge)
                        .foregroundColor(.bodyText)
                        .lineSpacing(SpacingKey.large.rawValue)

                    shareRow
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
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