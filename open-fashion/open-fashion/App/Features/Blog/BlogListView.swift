import SwiftUI

struct BlogListView: View {
    @State private var viewMode: PostCard.Mode = .list
    @State private var selectedTag: String = ""
    @State private var visibleCount = 3

    private let tags = ["All", "Lookbook", "Stories", "News"]

    @Environment(\.appNavigation) private var navigation

    private var posts: [Post] { BlogCatalog.shared.posts }

    var body: some View {
        PageLayout(showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
                    AppSectionHeader(title: "Blog")

                    postToolbar

                    switch viewMode {
                    case .list:
                        postList
                    case .grid:
                        postGrid
                    }

                    if visibleCount < posts.count {
                        AppButton(title: "Load more", tone: .secondary) {
                            withAnimation { visibleCount = min(visibleCount + 3, posts.count) }
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private var postToolbar: some View {
        HStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: SpacingKey.small.rawValue) {
                    ForEach(tags, id: \.self) { tag in
                        AppTag(label: tag, style: selectedTag == tag ? .fill : .border)
                            .onTapGesture { selectedTag = selectedTag == tag ? "" : tag }
                    }
                }
                .padding(.vertical, 2)
            }
            modeToggle(.list, icon: .listView)
            modeToggle(.grid, icon: .gridView)
        }
    }

    private var postList: some View {
        VStack(spacing: SpacingKey.xLarge.rawValue) {
            ForEach(Array(posts.prefix(visibleCount))) { post in
                VStack(spacing: SpacingKey.xLarge.rawValue) {
                    PostCard(post: post, mode: .list) {
                        navigation.openPost(post)
                    }
                    Divider()
                }
            }
        }
    }

    private var postGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: SpacingKey.large.rawValue) {
            ForEach(Array(posts.prefix(visibleCount))) { post in
                PostCard(post: post, mode: .grid) {
                    navigation.openPost(post)
                }
            }
        }
    }

    private func modeToggle(_ target: PostCard.Mode, icon: ImageKey) -> some View {
        Button {
            withAnimation { viewMode = target }
        } label: {
            icon.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(viewMode == target ? .primary : .iconInk)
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