import Combine
import Foundation

/// In-memory favorites. Shared singleton so the heart state stays
/// consistent everywhere a product card appears.
@MainActor
final class FavoritesStore: ObservableObject {
    nonisolated static let shared: FavoritesStore = MainActor.assumeIsolated { FavoritesStore() }

    @Published private(set) var ids: Set<String> = []

    func contains(_ productID: String) -> Bool {
        ids.contains(productID)
    }

    func toggle(_ productID: String) {
        if ids.contains(productID) {
            ids.remove(productID)
        } else {
            ids.insert(productID)
        }
    }
}
