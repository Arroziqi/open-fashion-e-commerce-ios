import Foundation

struct Brand: Identifiable, Hashable {
    let id: String
    let name: String
    let logoURL: URL?
}
