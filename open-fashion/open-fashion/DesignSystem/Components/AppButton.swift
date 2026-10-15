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
        /// Translucent pill for imagery backdrops: #000 40% + backdrop blur, radius 30.
        case glass
        /// Bare text label: no fill/border, regular 16/24 `titleActive`.
        case text

        static let glassScrimOpacity = 0.4

        var cornerRadius: CGFloat {
            switch self {
            case .glass: return CornerRadiusToken.tagPill.rawValue
            case .primary, .secondary, .text: return CornerRadiusToken.none.rawValue
            }
        }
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
                .clipShape(RoundedRectangle(cornerRadius: tone.cornerRadius))
                .overlay(
                    RoundedRectangle(cornerRadius: tone.cornerRadius)
                        .stroke(borderColor, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }

    private var content: some View {
        HStack(spacing: iconSpacing) {
            if case .leading(let icon) = icon {
                iconView(icon)
            }
            if case .both(let leading, _) = icon {
                iconView(leading)
            }
            Text(title).appFont(font)
            if case .trailing(let icon) = icon {
                iconView(icon)
            }
            if case .both(_, let trailing) = icon {
                iconView(trailing)
            }
        }
        .padding(.horizontal, horizontalPadding)
        .padding(.vertical, verticalPadding)
        .foregroundColor(foreground)
    }

    private var font: TypographyToken {
        tone == .text ? .bodyLarge : .buttonTitle
    }

    private var iconSpacing: CGFloat {
        tone == .text ? SpacingKey.small.rawValue : size.spacing
    }

    private var horizontalPadding: CGFloat {
        tone == .text ? SpacingKey.medium.rawValue : size.horizontalPadding
    }

    private var verticalPadding: CGFloat {
        tone == .text ? SpacingKey.medium.rawValue : size.verticalPadding
    }

    @ViewBuilder
    private var background: some View {
        switch tone {
        case .primary:
            Color.buttonFill
        case .secondary:
            Color.clear
        case .glass:
            // Figma "Background blur: 4" over a #000 40% scrim.
            // iOS has no radius-tunable backdrop blur; `.ultraThinMaterial`
            // is the closest match to Figma's soft 4px blur.
            RoundedRectangle(cornerRadius: tone.cornerRadius)
                .fill(Color.black.opacity(Tone.glassScrimOpacity))
                .background(
                    .ultraThinMaterial,
                    in: RoundedRectangle(cornerRadius: tone.cornerRadius)
                )
        case .text:
            Color.clear
        }
    }

    private var foreground: Color {
        switch tone {
        case .primary: return .buttonText
        case .secondary: return .titleActive
        case .glass: return .surfaceBright
        case .text: return .titleActive
        }
    }

    private var borderColor: Color {
        switch tone {
        case .primary: return .clear
        case .secondary: return .borderLine
        case .glass: return .clear
        case .text: return .clear
        }
    }

    private func iconView(_ key: ImageKey) -> some View {
        let side = tone == .text ? SpacingKey.large.rawValue : size.iconSize
        return key.image
            .renderingMode(.template)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: side, height: side)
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

#Preview("Glass") {
    ZStack {
        Image("productHome").resizable().scaledToFill()
        VStack(spacing: SpacingKey.large.rawValue) {
            AppButton(title: "Explore Collection", tone: .glass, size: .small) {}
            AppButton(title: "Shop now", tone: .glass) {}
            AppButton(title: "Add to bag", tone: .glass, size: .small, icon: .trailing(.shoppingBag)) {}
        }
    }
    .frame(height: 260)
    .clipped()
}