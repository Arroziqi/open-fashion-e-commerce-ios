import Foundation

enum HomeCollectionLayout: Hashable {
    case fullBleed
    case padded
}

struct HomeCollection: Identifiable, Hashable {
    let id: String
    let title: String
    let imageURL: URL?
    let imageAsset: String?
    let order: Int
    let layout: HomeCollectionLayout
}