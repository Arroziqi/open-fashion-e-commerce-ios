import Foundation
@testable import open_fashion

func decode<T: Decodable>(_ type: T.Type, _ json: String) throws -> T {
    try JSONDecoder().decode(type, from: Data(json.utf8))
}

@MainActor
func makeProduct(
    id: String = "p1",
    name: String = "Rust cable knit jumper",
    price: Double = 120,
    categoryId: String? = "knitwear",
    gender: String? = "Women"
) -> Product {
    Product(id: id, brand: "OF Atelier", name: name, price: price, imageAsset: "knitRust",
            sizes: ["S", "M"], categoryId: categoryId, gender: gender)
}
