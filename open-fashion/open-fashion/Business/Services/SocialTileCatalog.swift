import Combine
import Foundation

@MainActor
final class SocialTileCatalog: ObservableObject {
    nonisolated static let shared: SocialTileCatalog = MainActor.assumeIsolated { SocialTileCatalog() }

    @Published private(set) var tiles: [SocialTile] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        tiles = BundledDataProvider.syncSocialTiles()
    }

    func refetch() async {
        do {
            tiles = try await provider.socialTiles()
        } catch {
        }
    }
}