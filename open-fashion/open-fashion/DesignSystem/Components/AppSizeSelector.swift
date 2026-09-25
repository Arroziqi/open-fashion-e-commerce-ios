import SwiftUI

struct AppSizeSelector: View {
    let sizes: [String]
    let selected: String
    var onSelect: (String) -> Void = { _ in }

    var body: some View {
        HStack(spacing: SpacingKey.xSmall.rawValue) {
            ForEach(sizes, id: \.self) { size in
                Button {
                    onSelect(size)
                } label: {
                    Text(size)
                        .font(.custom(AppFont.tenorSans, size: 10))
                        .foregroundColor(selected == size ? .surfaceBright : .labelText)
                        .frame(width: 24, height: 24)
                        .background(selected == size ? Color.primary : Color.clear)
                        .overlay(Circle().stroke(borderColor(selected == size), lineWidth: 1))
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func borderColor(_ isSelected: Bool) -> Color {
        isSelected ? .primary : .borderLine
    }
}

#Preview("AppSizeSelector") {
    StatefulStringPreview(["S", "M", "L"], initial: "M") { sizes, selected in
        AppSizeSelector(sizes: sizes, selected: selected) { _ in }
    }
    .padding()
}

struct StatefulStringPreview<Value: View>: View {
    var content: ([String], String) -> Value

    init(_ sizes: [String], initial: String, @ViewBuilder content: @escaping ([String], String) -> Value) {
        _text = State(initialValue: initial)
        self.sizes = sizes
        self.content = content
    }

    let sizes: [String]
    @State private var text: String

    var body: some View {
        content(sizes, text)
    }
}