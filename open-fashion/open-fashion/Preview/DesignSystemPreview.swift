import SwiftUI

struct DesignSystemPreview: View {
    var body: some View {
        NavigationStack {
            ScrollView {
VStack(alignment: .leading, spacing: SpacingKey.xxLarge.rawValue) {
                colorsSection
                iconsSection
                typographySection
                spacingSection
                componentsSection
                utilitiesSection
                layoutSection
            }
                .padding()
            }
            .background(Color.background)
            .navigationTitle("Design System")
        }
    }

    // MARK: Colors

    private var colorsSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
            sectionTitle("Colors")
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 110))], spacing: SpacingKey.medium.rawValue) {
                ForEach(ColorKey.allCases, id: \.rawValue) { key in
                    swatch(key)
                }
            }
        }
    }

    private func swatch(_ key: ColorKey) -> some View {
        VStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: CornerRadiusToken.small.rawValue)
                .fill(key.color)
                .frame(height: 56)
                .overlay(
                    RoundedRectangle(cornerRadius: CornerRadiusToken.small.rawValue)
                        .stroke(Color.borderLine, lineWidth: 1)
                )
            Text(key.rawValue)
                .font(.caption)
                .foregroundColor(.labelText)
                .lineLimit(1)
        }
    }

    // MARK: Icons

    private var iconsSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
            sectionTitle("Icons")
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 44))], spacing: SpacingKey.medium.rawValue) {
                ForEach(ImageKey.allCases, id: \.rawValue) { key in
                    VStack(spacing: 4) {
                        key.image
                            .renderingMode(.template)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 24, height: 24)
                            .foregroundColor(.iconInk)
                        Text(key.rawValue)
                            .font(.system(size: 8))
                            .foregroundColor(.labelText)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }

    // MARK: Typography

    private var typographySection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
            sectionTitle("Typography")
            ForEach(typographySamples, id: \.token) { sample in
                VStack(alignment: .leading, spacing: 2) {
                    Text(sample.label)
                        .appStyle(sample.token)
                        .foregroundColor(.titleActive)
                    Text("\(sample.token.rawName) — \(Int(sample.token.size))pt")
                        .font(.system(size: 10))
                        .foregroundColor(.labelText)
                        .monospaced()
                }
            }
        }
    }

    private var typographySamples: [(token: TypographyToken, label: String)] {
        [
            (token: .heroAlt, label: "The quick brown fox"),
            (token: .title, label: "New Arrivals"),
            (token: .subTitle, label: "Shop by category"),
            (token: .subTitleLarge, label: "Shop by category"),
            (token: .bodyLarge, label: "Reversible angora cardigan"),
            (token: .bodyMedium, label: "Reversible angora cardigan"),
            (token: .bodySmall, label: "Reversible angora cardigan"),
            (token: .paragraph, label: "Reversible angora cardigan"),
            (token: .note, label: "Receive early access to new arrivals"),
            (token: .label, label: "4.8 Ratings"),
            (token: .caption, label: "S M L"),
            (token: .price, label: "$120.00"),
            (token: .buttonTitle, label: "Add to basket"),
            (token: .inputText, label: "Email address"),
        ]
    }

    // MARK: Spacing

    private var spacingSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.medium.rawValue) {
            sectionTitle("Spacing")
            ForEach(spacingSamples, id: \.0) { name, value in
                HStack {
                    Text(name)
                        .font(.system(size: 11))
                        .foregroundColor(.labelText)
                        .frame(width: 90, alignment: .leading)
                    Rectangle()
                        .fill(Color.primary)
                        .frame(width: value, height: 12)
                    Text("\(Int(value))")
                        .font(.system(size: 11))
                        .foregroundColor(.labelText)
                }
            }
        }
    }

    private var spacingSamples: [(String, CGFloat)] {
        [
            ("xxSmall", SpacingKey.xxSmall.rawValue),
            ("xSmall", SpacingKey.xSmall.rawValue),
            ("small", SpacingKey.small.rawValue),
            ("medium", SpacingKey.medium.rawValue),
            ("large", SpacingKey.large.rawValue),
            ("screenInset", SpacingKey.screenInset.rawValue),
            ("xLarge", SpacingKey.xLarge.rawValue),
            ("xxLarge", SpacingKey.xxLarge.rawValue),
            ("xxxLarge", SpacingKey.xxxLarge.rawValue),
        ]
    }

    // MARK: Components

    private var componentsSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionTitle("Components")

            Text("Buttons").appFont(.subTitle)
            AppButton(title: "Checkout", tone: .primary, size: .large, icon: .leading(.shoppingBag)) {}
            AppButton(title: "Submit", tone: .primary) {}
            AppButton(title: "Chat with us", tone: .secondary, size: .small) {}
            AppButton(title: "Back to home", tone: .secondary) {}

            Text("Tags").appFont(.subTitle)
            HStack(spacing: SpacingKey.small.rawValue) {
                AppTag(label: "Women", style: .border, showsClose: true) {}
                AppTag(label: "#2021", style: .fill)
            }

            Text("Header").appFont(.subTitle)
            AppHeader()

            Text("Footer").appFont(.subTitle)
            AppFooter()
        }
    }

    // MARK: Utilities

    private var utilitiesSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionTitle("Utilities")

            Text("Text inputs").appFont(.subTitle)
            StatefulPreview("") { text in
                VStack(spacing: SpacingKey.large.rawValue) {
                    AppTextField(placeholder: "Email address", text: text)
                    AppSearchField(placeholder: "Dress", text: text)
                }
            }

            Text("Selection & feedback").appFont(.subTitle)
            StatefulStringPreview(["S", "M", "L"], initial: "M") { sizes, selected in
                AppSizeSelector(sizes: sizes, selected: selected) { _ in }
            }
            StatefulIntPreview(1) { value in
                AppQuantityStepper(quantity: value) { _ in }
            }
            AppRating(score: 4.8)

            Text("Pagination").appFont(.subTitle)
            StatefulIntPreview(2) { value in
                AppPagination(pageCount: 5, currentPage: value)
            }
        }
    }

    // MARK: Layout helpers

    private var layoutSection: some View {
        VStack(alignment: .leading, spacing: SpacingKey.large.rawValue) {
            sectionTitle("Layout")

            Text("Section header").appFont(.subTitle)
            AppSectionHeader(title: "New Arrivals")
            AppSectionHeader(title: "You may also like", subtitle: "Handpicked just for you", actionTitle: "View all") {}

            Text("Card surface").appFont(.subTitle)
            Text("Card content")
                .appFont(.bodyMedium)
                .appCard(padding: EdgeInsets(
                    top: SpacingKey.large.rawValue,
                    leading: SpacingKey.large.rawValue,
                    bottom: SpacingKey.large.rawValue,
                    trailing: SpacingKey.large.rawValue
                ))
        }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .appFont(.title)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private extension TypographyToken {
    var rawName: String {
        "\(self)".camelCaseToWords
    }

    var size: CGFloat {
        switch self {
        case .heroAlt: return 38
        case .title: return 18
        case .subTitle: return 14
        case .subTitleLarge: return 16
        case .bodyLarge: return 16
        case .bodyMedium: return 14
        case .bodySmall: return 12
        case .paragraph: return 16
        case .note: return 14
        case .label: return 12
        case .caption: return 10
        case .price: return 15
        case .buttonTitle: return 16
        case .inputText: return 14
        }
    }
}

private extension String {
    var camelCaseToWords: String {
        var result = ""
        for (index, char) in enumerated() {
            if index > 0 && char.isUppercase { result += " " }
            result.append(char)
        }
        return result.capitalized
    }
}

#Preview("Light") {
    DesignSystemPreview()
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    DesignSystemPreview()
        .preferredColorScheme(.dark)
}