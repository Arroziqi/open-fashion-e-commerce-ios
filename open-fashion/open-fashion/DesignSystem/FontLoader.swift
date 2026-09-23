import CoreGraphics
import CoreText
import Foundation

enum FontLoader {
    static func registerBundledFonts() {
        guard let resourceURL = Bundle.main.resourceURL else { return }
        let fileManager = FileManager.default
        guard let enumerator = fileManager.enumerator(
            at: resourceURL,
            includingPropertiesForKeys: nil
        ) else { return }

        for case let url as URL in enumerator where url.pathExtension.lowercased() == "ttf" {
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }
}