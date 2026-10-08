import Combine
import Foundation

@MainActor
final class TrendingTagCatalog: ObservableObject {
    nonisolated static let shared: TrendingTagCatalog = MainActor.assumeIsolated { TrendingTagCatalog() }

    @Published private(set) var tags: [TrendingTag] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        tags = BundledDataProvider.syncTrendingTags()
    }

    func refetch() async {
        do {
            tags = try await provider.trendingTags()
        } catch {
        }
    }
}