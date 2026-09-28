import Foundation

struct Hero: Identifiable, Hashable {
    let id: String
    let title: String
    let cta: String
    let imageURL: URL?
    let imageAsset: String?
}