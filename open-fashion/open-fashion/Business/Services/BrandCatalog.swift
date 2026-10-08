import Combine
import Foundation

@MainActor
final class BrandCatalog: ObservableObject {
    nonisolated static let shared: BrandCatalog = MainActor.assumeIsolated { BrandCatalog() }

    @Published private(set) var brands: [Brand] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        brands = BundledDataProvider.syncBrands()
    }

    func refetch() async {
        do {
            brands = try await provider.brands()
        } catch {
        }
    }
}
