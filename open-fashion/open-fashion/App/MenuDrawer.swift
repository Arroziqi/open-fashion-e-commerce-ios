import SwiftUI

/// Figma Menu = slide-in drawer from the left edge, over dimmed content.
struct MenuDrawer<Content: View>: View {
    let isPresented: Bool
    var onClose: () -> Void = {}
    var onSelect: (AppRoute) -> Void = { _ in }
    @ViewBuilder let content: Content

    @State private var selectedRoute: AppRoute?

    var body: some View {
        content
            .overlay {
                if isPresented {
                    ZStack(alignment: .leading) {
                        Color.black.opacity(0.3)
                            .onTapGesture(perform: onClose)
                            .transition(.opacity)

                        drawer
                            .transition(.move(edge: .leading))
                    }
                    // Leave the header strip visible so the hamburger
                    // (which turns into an X) stays tappable to close.
                    .padding(.top, 60)
                    .ignoresSafeArea(edges: .bottom)
                }
            }
            .animation(.easeInOut(duration: 0.25), value: isPresented)
    }

    private var drawer: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                menuRow("Home", .home)
                menuRow("Shop", .category(.grid))
                menuRow("New Arrival", .category(.grid))
                menuRow("Collection", .collection)
                menuRow("Our Story", .ourStory)
                menuRow("Blog", .blogList)
                menuRow("Contact", .contact)
            }

            Spacer()

            Rectangle()
                .fill(Color.dividerLine)
                .frame(height: 1)

            menuRow("Design System", .designSystem)
                .padding(.horizontal)
                .padding(.vertical, SpacingKey.large.rawValue)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .frame(width: 300)
        .background(Color.surfaceBright)
    }

    private func menuRow(_ label: String, _ route: AppRoute) -> some View {
        Button {
            onSelect(route)
        } label: {
            HStack {
                Text(label).appFont(.subTitleLarge)
                Spacer()
                ImageKey.forwardArrow.image
                    .renderingMode(.template)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16, height: 16)
                    .foregroundColor(.labelText)
            }
            .padding(.vertical, SpacingKey.large.rawValue)
            .padding(.horizontal)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .foregroundColor(.titleActive)
    }
}

struct MenuDrawerPreview: View {
    var body: some View {
        MenuDrawer(isPresented: true, onSelect: { _ in }) {
            Color.white
        }
    }
}

#Preview("Menu drawer") {
    MenuDrawerPreview()
}