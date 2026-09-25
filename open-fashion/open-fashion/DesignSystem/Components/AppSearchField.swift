import SwiftUI

struct AppSearchField: View {
    let placeholder: String
    @Binding var text: String
    var showsClearButton = true

    @FocusState private var isFocused: Bool

    var body: some View {
        HStack(spacing: SpacingKey.medium.rawValue) {
            TextField(placeholder, text: $text)
                .font(.custom(AppFont.tenorSans, size: 16))
                .foregroundColor(.titleActive)
                .focused($isFocused)

            if showsClearButton && !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    ImageKey.close.image
                        .renderingMode(.template)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 16, height: 16)
                        .padding(6)
                        .background(Color.surfaceInput)
                        .clipShape(Circle())
                        .foregroundColor(.iconInk)
                }
            }

            ImageKey.search.image
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundColor(.iconInk)
        }
        .padding(.vertical, SpacingKey.small.rawValue)
        .overlay(
            Rectangle()
                .fill(isFocused ? Color.primary : Color.placeholderText.opacity(0.5))
                .frame(height: 1)
                .offset(y: SpacingKey.large.rawValue),
            alignment: .bottom
        )
    }
}

#Preview("AppSearchField") {
    StatefulPreview("") { text in
        AppSearchField(placeholder: "Dress", text: text)
            .padding()
    }
}