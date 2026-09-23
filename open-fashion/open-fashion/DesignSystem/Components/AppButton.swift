import SwiftUI

struct AppButton: View {
    enum Size {
        case small, medium, large

        var horizontalPadding: CGFloat {
            switch self {
            case .small: return 30
            case .medium: return 33
            case .large: return 0
            }
        }

        var verticalPadding: CGFloat {
            switch self {
            case .small: return 8
            case .medium: return 12
            case .large: return 0
            }
        }

        var height: CGFloat? {
            switch self {
            case .large: return 56
            default: return nil
            }
        }

        var iconSize: CGFloat {
            switch self {
            case .small: return 20
            case .medium: return 20
            case .large: return 24
            }
        }

        var spacing: CGFloat {
            switch self {
            case .small: return 8
            case .medium: return 16
            case .large: return 24
            }
        }
    }

    enum Tone {
        case primary, secondary
    }

    enum Icon {
        case none
        case leading(ImageKey)
        case trailing(ImageKey)
        case both(ImageKey, ImageKey)
    }

    let title: String
    var tone: Tone = .primary
    var size: Size = .medium
    var icon: Icon = .none
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            content
                .frame(maxWidth: size == .large ? .infinity : nil)
                .frame(height: size.height)
                .background(background)
                .overlay(
                    RoundedRectangle(cornerRadius: CornerRadiusToken.none.rawValue)
                        .stroke(borderColor, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }

    private var content: some View {
        HStack(spacing: size.spacing) {
            if case .leading(let icon) = icon {
                iconView(icon)
            }
            if case .both(let leading, _) = icon {
                iconView(leading)
            }
            Text(title).appFont(.buttonTitle)
            if case .trailing(let icon) = icon {
                iconView(icon)
            }
            if case .both(_, let trailing) = icon {
                iconView(trailing)
            }
        }
        .padding(.horizontal, size.horizontalPadding)
        .padding(.vertical, size.verticalPadding)
        .foregroundColor(foreground)
    }

    @ViewBuilder
    private var background: some View {
        switch tone {
        case .primary:
            Color.buttonFill
        case .secondary:
            Color.clear
        }
    }

    private var foreground: Color {
        switch tone {
        case .primary: return .buttonText
        case .secondary: return .titleActive
        }
    }

    private var borderColor: Color {
        switch tone {
        case .primary: return .clear
        case .secondary: return .borderLine
        }
    }

    private func iconView(_ key: ImageKey) -> some View {
        key.image
            .renderingMode(.template)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: size.iconSize, height: size.iconSize)
    }
}

// MARK: - Previews

#Preview("Primary / all sizes") {
    VStack(spacing: SpacingKey.large.rawValue) {
        AppButton(title: "Checkout", tone: .primary, size: .large, icon: .leading(.shoppingBag)) {}
        AppButton(title: "Submit", tone: .primary) {}
        AppButton(title: "Add to cart", tone: .primary, size: .small, icon: .trailing(.forwardArrow)) {}
    }
    .padding()
}

#Preview("Secondary") {
    VStack(spacing: SpacingKey.large.rawValue) {
        AppButton(title: "Checkout", tone: .secondary, size: .large, icon: .leading(.shoppingBag)) {}
        AppButton(title: "Back to home", tone: .secondary) {}
        AppButton(title: "Chat with us", tone: .secondary, size: .small) {}
    }
    .padding()
}