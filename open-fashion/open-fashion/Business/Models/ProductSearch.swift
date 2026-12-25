import Foundation

extension Array where Element == Product {
    /// Products whose name, brand, category or gender contain every word of
    /// `query`. An empty query matches nothing: the search screen shows recent
    /// searches instead.
    func matching(_ query: String, gender: String? = nil) -> [Product] {
        let words = query.split(whereSeparator: \.isWhitespace)
        guard !words.isEmpty else { return [] }
        return filter { product in
            if let gender, product.gender != gender { return false }
            let text = [product.name, product.brand, product.categoryId, product.gender]
                .compactMap { $0 }
                .joined(separator: " ")
            return words.allSatisfy { text.localizedCaseInsensitiveContains($0) }
        }
    }
}
