import SwiftUI

struct CollectionLandingView: View {
    @Environment(\.appNavigation) private var navigation

    private var collections: [Collection] { CollectionCatalog.shared.collections }

    var body: some View {
        PageLayout(showsFooter: true) {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                    AppSectionHeader(title: "Collections")

                    VStack(spacing: SpacingKey.xLarge.rawValue) {
                        ForEach(collections) { collection in
                            collectionBlock(collection)
                        }
                    }
                }
                .padding(.vertical, SpacingKey.xLarge.rawValue)
                .padding(.horizontal, SpacingKey.screenInset.rawValue)
            }
        }
    }

    private func collectionBlock(_ collection: Collection) -> some View {
        Button {
            navigation.openCollectionDetail(collection)
        } label: {
            ZStack(alignment: .bottomLeading) {
                Image(collection.image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 280)
                    .frame(maxWidth: .infinity)
                    .clipped()

                LinearGradient(
                    colors: [.black.opacity(0.65), .clear],
                    startPoint: .bottom, endPoint: .top
                )

                VStack(alignment: .leading, spacing: SpacingKey.small.rawValue) {
                    Text(collection.title).appFont(.title)
                    Text(collection.subtitle)
                        .appFont(.bodySmall)
                        .foregroundColor(.white.opacity(0.85))
                }
                .padding()
                .foregroundColor(.white)

                HStack {
                    Spacer()
                    ImageKey.forwardArrow.image
                        .renderingMode(.template)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 24, height: 24)
                        .foregroundColor(.white)
                        .padding()
                }
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview("Collection landing") {
    NavigationStack {
        CollectionLandingView()
    }
    .environment(\.appNavigation, AppNavigation())
}