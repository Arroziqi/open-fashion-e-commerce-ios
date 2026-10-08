import Combine
import Foundation

@MainActor
final class OpenFashionFeatureCatalog: ObservableObject {
    nonisolated static let shared: OpenFashionFeatureCatalog = MainActor.assumeIsolated { OpenFashionFeatureCatalog() }

    @Published private(set) var features: [OpenFashionFeature] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        features = BundledDataProvider.syncOpenFashionFeatures()
    }

    func refetch() async {
        do {
            features = try await provider.openFashionFeatures()
        } catch {
        }
    }
}