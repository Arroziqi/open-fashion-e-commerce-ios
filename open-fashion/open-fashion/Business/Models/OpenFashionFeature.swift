import Foundation

struct OpenFashionFeature: Identifiable, Hashable {
    let id: String
    let iconURL: URL?
    let iconAsset: String?
    let text: String
}