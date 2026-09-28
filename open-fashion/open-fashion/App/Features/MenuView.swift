import SwiftUI

struct MenuView: View {
    var onSelect: (AppRoute) -> Void = { _ in }

    private let mainLinks: [(String, AppRoute)] = [
        ("Home", .home),
        ("Shop", .category(.grid)),
        ("New Arrival", .category(.grid)),
        ("Collection", .collection),
        ("Our Story", .ourStory),
        ("Blog", .blogList),
        ("Contact", .contact),
    ]

    private let secondaryLinks: [(String, AppRoute)] = [
        ("Design System", .designSystem),
    ]

    var body: some View {
        PageLayout(showsBack: true, onBack: back, showsFooter: false) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    AppSectionHeader(title: "Menu")
                        .padding(.bottom, SpacingKey.large.rawValue)

                    ForEach(mainLinks, id: \.1) { link in
                        VStack(spacing: 0) {
                            Button {
                                onSelect(link.1)
                            } label: {
                                HStack {
                                    Text(link.0).appFont(.subTitleLarge)
                                    Spacer()
                                    ImageKey.forwardArrow.image
                                        .renderingMode(.template)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 16, height: 16)
                                        .foregroundColor(.labelText)
                                }
                                .padding(.vertical, SpacingKey.large.rawValue)
                            }
                            .buttonStyle(.plain)

                            Rectangle()
                                .fill(Color.dividerLine)
                                .frame(height: 1)
                        }
                    }

                    ForEach(secondaryLinks, id: \.1) { link in
                        VStack(spacing: 0) {
                            Button {
                                onSelect(link.1)
                            } label: {
                                HStack {
                                    Text(link.0).appFont(.subTitleLarge)
                                    Spacer()
                                    ImageKey.forwardArrow.image
                                        .renderingMode(.template)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 16, height: 16)
                                        .foregroundColor(.labelText)
                                }
                                .padding(.vertical, SpacingKey.large.rawValue)
                            }
                            .buttonStyle(.plain)

                            Rectangle()
                                .fill(Color.dividerLine)
                                .frame(height: 1)
                        }
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private func back() {}
}

#Preview("Menu") {
    NavigationStack {
        MenuView()
    }
    .environment(\.appNavigation, AppNavigation())
}