import Foundation

struct SocialTile: Identifiable, Hashable {
    let id: String
    let imageURL: URL?
    let imageAsset: String?
    let username: String
}