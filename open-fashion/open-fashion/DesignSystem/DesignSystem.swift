import SwiftUI
import UIKit

// MARK: - Design System
// Semantic tokens. Assets in Assets.xcassets are the source of truth:
// - Colors/<Token.colorset>  -> swap hex here to rebrand
// - Icons/<Name>.imageset    -> swap .svg here to rebrand
// Names/keys below stay stable across projects.

enum DesignSystem {}

// MARK: - Fonts

enum AppFont {
    static let tenorSans = "TenorSans"
    static let soraRegular = "Sora-Regular"
    static let soraMedium = "Sora-Medium"
    static let soraSemiBold = "Sora-SemiBold"
    static let soraBold = "Sora-Bold"

    static let bodoniModaRegular = "BodoniModa28pt-Regular"
    static let bodoniModaItalic = "BodoniModa28pt-Italic"
    static let bodoniModaBold = "BodoniModa28pt-Bold"
    static let bodoniModaBoldItalic = "BodoniModa28pt-BoldItalic"
}

// MARK: - Colors

enum ColorKey: String, CaseIterable {
    // Brand
    case primary = "Primary"                     // #DD8560
    case primaryDark = "PrimaryDark"             // #A8715A

    // Background / surface
    case background = "GrayscaleBackground"      // page background    #F8F0E7
    case surface = "White"                       // cards              #FFFFFF
    case surfaceBright = "GrayscaleOffWhite"     // panel contrast     #FCFCFC
    case surfaceInput = "GrayscaleInputBg"       // input fill         #F9F9F9

    // Text
    case titleActive = "GrayscaleTitle"          // heading / body main #000000
    case bodyText = "GrayscaleBody"              // body text          #333333
    case labelText = "GrayscaleLabel"            // muted text         #555555
    case placeholderText = "GrayscalePlaceholder"// placeholder        #888888

    // Lines
    case borderLine = "GrayscaleBorder"          // 1px borders        #DEDEDE
    case dividerLine = "GrayscaleLine"           // dividers           #E0CFBA

    // Icon inks
    case iconInk = "IconInk"                     // icon strokes       #14142B

    // Buttons (adaptive light/dark)
    case buttonFill = "ButtonFill"               // button background  #000000 / #F4EEE5
    case buttonText = "ButtonText"               // button label       #FCFCFC / #141210

    // Selection
    case tabActive = "TabActive"                 // active tab label   #212806

    var color: Color { Color(rawValue) }
    var uiColor: UIColor { UIColor(named: rawValue) ?? .clear }
}

extension Color {
    static let primary = Color(ColorKey.primary.rawValue)
    static let primaryDark = Color(ColorKey.primaryDark.rawValue)
    static let background = Color(ColorKey.background.rawValue)
    static let surface = Color(ColorKey.surface.rawValue)
    static let surfaceBright = Color(ColorKey.surfaceBright.rawValue)
    static let surfaceInput = Color(ColorKey.surfaceInput.rawValue)
    static let titleActive = Color(ColorKey.titleActive.rawValue)
    static let bodyText = Color(ColorKey.bodyText.rawValue)
    static let labelText = Color(ColorKey.labelText.rawValue)
    static let placeholderText = Color(ColorKey.placeholderText.rawValue)
    static let borderLine = Color(ColorKey.borderLine.rawValue)
    static let dividerLine = Color(ColorKey.dividerLine.rawValue)
    static let iconInk = Color(ColorKey.iconInk.rawValue)
    static let buttonFill = Color(ColorKey.buttonFill.rawValue)
    static let buttonText = Color(ColorKey.buttonText.rawValue)
    static let tabActive = Color(ColorKey.tabActive.rawValue)
}

// MARK: - Layout

enum SpacingKey: CGFloat {
    case xxSmall = 2
    case xSmall = 4
    case small = 8
    case medium = 12
    case cardGap = 15         // gap antar product card (off 8px grid, Figma)
    case large = 16
    case screenInset = 20       // screen content inset
    case xLarge = 24
    case xxLarge = 32
    case xxxLarge = 48
}

enum CornerRadiusToken: CGFloat {
    case none = 0
    case small = 8
    case medium = 12
    case tagPill = 30
    case full = 999
}

// MARK: - Icons

enum ImageKey: String, CaseIterable {
    case menu = "Menu"
    case search = "Search"
    case shoppingBag = "ShoppingBag"
    case heart = "Heart"
    case heartFilled = "HeartFilled"
    case bookmark = "Bookmark"
    case bookmarkFilled = "BookmarkFilled"
    case plus = "Plus"
    case close = "Close"
    case refresh = "Refresh"
    case tag = "Tag"
    case forwardArrow = "ForwardArrow"
    case backward = "Backward"
    case forward = "Forward"
    case up = "Up"
    case down = "Down"
    case call = "Call"
    case location = "Location"
    case filter = "Filter"
    case gridView = "GridView"
    case gallery = "Gallery"
    case listView = "ListView"
    case exportIcon = "Export"
    case resize = "Resize"
    case voucher = "Voucher"
    case shipping = "Shipping"
    case doorToDoor = "DoorToDoor"
    case doNotBleach = "DoNotBleach"
    case doNotTumbleDry = "DoNotTumbleDry"
    case doNotWash = "DoNotWash"
    case ironLowTemp = "IronLowTemp"
    case star = "Star"
    case truck = "Truck"
    case logo = "Logo"
    case chatMessage = "ChatMessage"
    case addMessage = "AddMessage"
    case twitter = "Twitter"
    case instagram = "Instagram"
    case x = "X"
    case youtube = "YouTube"

    var image: Image { Image(rawValue) }
    var uiImage: UIImage? { UIImage(named: rawValue) }
}

// MARK: - Typography

enum TypographyToken {
    // Display
    case heroAlt           // large display heading (Bodoni Moda Bold Italic in Figma; falls back to Tenor Sans)
    case title             // 18pt uppercase section title
    case subTitle          // 14pt uppercase label
    case subTitleLarge     // 16pt uppercase label

    // Body
    case bodyLarge         // 16pt
    case bodyMedium        // 14pt
    case bodySmall         // 12pt
    case paragraph         // 16/20 body copy
    case note              // 14/22 relaxed body copy
    case label             // 12pt muted
    case caption           // 10pt

    // Action / input
    case price             // 15pt price
    case buttonTitle       // 16pt uppercase
    case inputText         // 14pt uppercase input

    var font: Font {
        switch self {
        case .heroAlt:        return .custom(AppFont.bodoniModaBoldItalic, size: 38, relativeTo: .largeTitle)
        case .title:          return .custom(AppFont.tenorSans, size: 18, relativeTo: .title2)
        case .subTitle:       return .custom(AppFont.tenorSans, size: 14, relativeTo: .headline)
        case .subTitleLarge:  return .custom(AppFont.tenorSans, size: 16, relativeTo: .headline)
        case .bodyLarge:      return .custom(AppFont.tenorSans, size: 16, relativeTo: .body)
        case .bodyMedium:     return .custom(AppFont.tenorSans, size: 14, relativeTo: .body)
        case .bodySmall:      return .custom(AppFont.tenorSans, size: 12, relativeTo: .subheadline)
        case .paragraph:      return .custom(AppFont.tenorSans, size: 16, relativeTo: .body)
        case .note:           return .custom(AppFont.tenorSans, size: 14, relativeTo: .body)
        case .label:          return .custom(AppFont.tenorSans, size: 12, relativeTo: .subheadline)
        case .caption:        return .custom(AppFont.tenorSans, size: 10, relativeTo: .caption)
        case .price:          return .custom(AppFont.tenorSans, size: 15, relativeTo: .body)
        case .buttonTitle:    return .custom(AppFont.tenorSans, size: 16, relativeTo: .body)
        case .inputText:      return .custom(AppFont.tenorSans, size: 14, relativeTo: .body)
        }
    }

    var uiFont: UIFont {
        switch self {
        case .heroAlt:       return UIFont(name: AppFont.bodoniModaBoldItalic, size: 38) ?? .systemFont(ofSize: 38, weight: .bold)
        case .title:         return UIFont(name: AppFont.tenorSans, size: 18) ?? .systemFont(ofSize: 18, weight: .semibold)
        case .subTitle:      return UIFont(name: AppFont.tenorSans, size: 14) ?? .systemFont(ofSize: 14)
        case .subTitleLarge: return UIFont(name: AppFont.tenorSans, size: 16) ?? .systemFont(ofSize: 16)
        case .bodyLarge:     return UIFont(name: AppFont.tenorSans, size: 16) ?? .systemFont(ofSize: 16)
        case .bodyMedium:    return UIFont(name: AppFont.tenorSans, size: 14) ?? .systemFont(ofSize: 14)
        case .bodySmall:     return UIFont(name: AppFont.tenorSans, size: 12) ?? .systemFont(ofSize: 12)
        case .paragraph:     return UIFont(name: AppFont.tenorSans, size: 16) ?? .systemFont(ofSize: 16)
        case .note:          return UIFont(name: AppFont.tenorSans, size: 14) ?? .systemFont(ofSize: 14)
        case .label:         return UIFont(name: AppFont.tenorSans, size: 12) ?? .systemFont(ofSize: 12)
        case .caption:       return UIFont(name: AppFont.tenorSans, size: 10) ?? .systemFont(ofSize: 10)
        case .price:         return UIFont(name: AppFont.tenorSans, size: 15) ?? .systemFont(ofSize: 15)
        case .buttonTitle:   return UIFont(name: AppFont.tenorSans, size: 16) ?? .systemFont(ofSize: 16, weight: .medium)
        case .inputText:     return UIFont(name: AppFont.tenorSans, size: 14) ?? .systemFont(ofSize: 14)
        }
    }

    var lineHeight: CGFloat {
        switch self {
        case .heroAlt:       return 44
        case .title:         return 40
        case .subTitle:      return 20
        case .subTitleLarge: return 24
        case .bodyLarge:     return 24
        case .bodyMedium:    return 24
        case .bodySmall:     return 18
        case .paragraph:     return 20
        case .note:          return 22
        case .label:         return 14
        case .caption:       return 12
        case .price:         return 24
        case .buttonTitle:   return 24
        case .inputText:     return 24
        }
    }

    // Figma letter-spacing in em -> points
    var tracking: CGFloat {
        switch self {
        case .heroAlt:       return 1.2    // 0.0313em
        case .title:         return 4.0    // 0.2222em
        case .subTitle:      return 2.0    // 0.1429em
        case .subTitleLarge: return 2.0    // 0.125em
        case .inputText:     return 0.15   // 0.01em
        default:             return 0
        }
    }

    var isUppercase: Bool {
        switch self {
        case .heroAlt, .title, .subTitle, .subTitleLarge, .buttonTitle, .inputText:
            return true
        default:
            return false
        }
    }
}

// MARK: - SwiftUI conveniences

extension View {
    func appFont(_ token: TypographyToken) -> some View {
        self
            .font(token.font)
            .tracking(token.tracking)
            .textCase(token.isUppercase ? .uppercase : nil)
            .lineSpacing(token.lineHeight - token.uiFont.lineHeight)
    }

    func appIcon(_ key: ImageKey, size: CGFloat, tint: Color = .iconInk) -> some View {
        key.image
            .renderingMode(.template)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: size, height: size)
            .foregroundColor(tint)
    }
}

extension Text {
    func appStyle(_ token: TypographyToken) -> some View {
        self.appFont(token)
    }
}

// MARK: - Hex color helper
// For one-off colors that don't have a colorset token yet (e.g. spec values
// like F2F2F2 / C4C4C4). Prefer `ColorKey` once a token exists.

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
