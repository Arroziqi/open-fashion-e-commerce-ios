import SwiftUI

struct AppTag: View {
    enum Style {
        case fill
        case border
    }

    let label: String
    var style: Style = .fill
    var showsClose = false
    var onClose: (() -> Void)? = nil

    var body: some View {
        HStack(spacing: showsClose ? 6 : 10) {
            Text(label).appFont(.bodyMedium)
            if showsClose {
                Button {
                    onClose?()
                } label: {
                    ImageKey.close.image
                        .renderingMode(.template)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 16, height: 16)
                        .foregroundColor(.bodyText)
                }
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(backgroundColor)
        .overlay(
            Capsule()
                .stroke(borderColor, lineWidth: 1)
        )
        .clipShape(Capsule())
        .foregroundColor(.bodyText)
    }

    private var backgroundColor: Color {
        switch style {
        case .fill: return .surfaceInput
        case .border: return .clear
        }
    }

    private var borderColor: Color {
        switch style {
        case .fill: return .clear
        case .border: return .borderLine
        }
    }
}

#Preview("Tags") {
    HStack(spacing: SpacingKey.small.rawValue) {
        AppTag(label: "Women", style: .border, showsClose: true) {}
        AppTag(label: "#2021", style: .fill)
    }
    .padding()
}