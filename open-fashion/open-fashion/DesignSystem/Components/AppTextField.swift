import SwiftUI

struct AppTextField: View {
    let placeholder: String
    @Binding var text: String

    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            TextField(placeholder, text: $text)
                .font(.custom(AppFont.tenorSans, size: 15))
                .foregroundColor(.titleActive)
                .padding(.vertical, SpacingKey.medium.rawValue)
                .focused($isFocused)

            Rectangle()
                .fill(isFocused ? Color.primary : Color.borderLine)
                .frame(height: 1)
        }
        .frame(height: 50)
    }
}

#Preview("AppTextField") {
    StatefulPreview("") { text in
        VStack(spacing: SpacingKey.large.rawValue) {
            AppTextField(placeholder: "Email address", text: text)
        }
        .padding()
    }
}

// MARK: - Stateful preview helper

struct StatefulPreview<Value: View>: View {
    var content: (Binding<String>) -> Value

    init(_ initial: String, @ViewBuilder content: @escaping (Binding<String>) -> Value) {
        _text = State(initialValue: initial)
        self.content = content
    }

    @State private var text: String

    var body: some View {
        content($text)
    }
}