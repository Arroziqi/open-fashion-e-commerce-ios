import Combine
import Foundation

@MainActor
final class HeroCatalog: ObservableObject {
    nonisolated static let shared: HeroCatalog = MainActor.assumeIsolated { HeroCatalog() }

    @Published private(set) var heroes: [Hero] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        heroes = BundledDataProvider.syncHeroes()
    }

    func refetch() async {
        do {
            heroes = try await provider.hero()
        } catch {
        }
    }
}
