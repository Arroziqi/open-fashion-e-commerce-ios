import Combine
import Foundation

@MainActor
final class CollectionCatalog: ObservableObject {
    nonisolated static let shared: CollectionCatalog = MainActor.assumeIsolated { CollectionCatalog() }

    @Published private(set) var collections: [Collection] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        collections = BundledDataProvider.syncCollections()
    }

    func refetch() async {
        do {
            collections = try await provider.collections()
        } catch {
        }
    }
}