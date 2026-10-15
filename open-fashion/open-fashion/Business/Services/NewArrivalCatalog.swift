import Combine
import Foundation

/// New Arrival home section catalog. Backed by `DataProviding`.
/// Uses its own endpoint (`newArrivals`) so the section can evolve
/// independently — swap `provider` for the real backend later.
@MainActor
final class NewArrivalCatalog: ObservableObject {
    nonisolated static let shared: NewArrivalCatalog = MainActor.assumeIsolated { NewArrivalCatalog() }

    @Published private(set) var products: [Product] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        // Scaffold loads bundled JSON synchronously so screens render instantly.
        // Backend phase: replace with `Task { await refetch() }` + loading states.
        products = BundledDataProvider.syncNewArrivals()
    }

    func refetch() async {
        do {
            products = try await provider.newArrivals()
        } catch {
            // Surface via error state in the backend phase.
        }
    }
}
