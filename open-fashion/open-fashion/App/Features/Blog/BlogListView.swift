import SwiftUI

struct BlogListView: View {
    @State private var viewMode: PostCard.Mode = .large
    @State private var selectedTag: String = ""

    private let tags = ["All", "Lookbook", "Stories", "News"]

    @Environment(\.appNavigation) private var navigation

    private var posts: [Post] { BlogCatalog.shared.posts }

    private var filteredPosts: [Post] {
        guard !selectedTag.isEmpty, selectedTag != "All" else { return posts }
        return posts.filter { $0.tag?.caseInsensitiveCompare(selectedTag) == .orderedSame }
    }

    var body: some View {
        PageLayout(showsBack: true, showsFooter: true) {
            ScrollView {
                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                        AppSectionHeader(title: "Blog")

                        postToolbar

                        postList
                    }
                    .padding(.vertical, SpacingKey.xLarge.rawValue)
                    .padding(.horizontal, SpacingKey.screenInset.rawValue)

                    AppFooter()
                }
            }
        }
    }

    private var postToolbar: some View {
        HStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: SpacingKey.small.rawValue) {
                    ForEach(tags, id: \.self) { tag in
                        Button {
                            selectedTag = selectedTag == tag ? "" : tag
                        } label: {
                            AppTag(label: tag, style: selectedTag == tag ? .fill : .border)
                        }
                        .buttonStyle(.plain)
                        .contentShape(Rectangle())
                    }
                }
                .padding(.vertical, 2)
            }
            viewToggleButton
        }
    }

    private var postList: some View {
        VStack(spacing: viewMode == .large ? SpacingKey.xLarge.rawValue : SpacingKey.large.rawValue) {
            ForEach(filteredPosts) { post in
                PostCard(post: post, mode: viewMode) {
                    navigation.openPost(post)
                }
            }
        }
    }

    private var viewToggleButton: some View {
        Button {
            withAnimation { viewMode = viewMode == .large ? .detail : .large }
        } label: {
            (viewMode == .large ? ImageKey.gridView : ImageKey.listView).image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(.iconInk)
        }
        .buttonStyle(.plain)
    }
}

#Preview("Blog list") {
    NavigationStack {
        BlogListView()
    }
    .environment(\.appNavigation, AppNavigation())
}
