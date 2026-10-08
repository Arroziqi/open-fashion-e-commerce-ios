import Combine
import Foundation

@MainActor
final class HomeCollectionCatalog: ObservableObject {
    nonisolated static let shared: HomeCollectionCatalog = MainActor.assumeIsolated { HomeCollectionCatalog() }

    @Published private(set) var items: [HomeCollection] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        items = BundledDataProvider.syncHomeCollections()
            .sorted { $0.order < $1.order }
    }

    func refetch() async {
        do {
            items = try await provider.homeCollections()
                .sorted { $0.order < $1.order }
        } catch {
        }
    }
}