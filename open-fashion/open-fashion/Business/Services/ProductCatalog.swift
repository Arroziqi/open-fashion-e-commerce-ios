import Combine
import Foundation

/// Screen-facing catalog. Backed by `DataProviding`.
/// Swap `provider` here to load from the real backend later — no view change.
@MainActor
final class ProductCatalog: ObservableObject {
    nonisolated static let shared: ProductCatalog = MainActor.assumeIsolated { ProductCatalog() }

    @Published private(set) var products: [Product] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        // Scaffold loads bundled JSON synchronously so screens render instantly.
        // Backend phase: replace with `Task { await refetch() }` + loading states.
        products = BundledDataProvider.syncProducts()
    }

    func refetch() async {
        do {
            products = try await provider.products()
        } catch {
            // Surface via error state in the backend phase.
        }
    }
}