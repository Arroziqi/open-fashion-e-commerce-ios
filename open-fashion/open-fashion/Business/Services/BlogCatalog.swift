import Combine
import Foundation

@MainActor
final class BlogCatalog: ObservableObject {
    nonisolated static let shared: BlogCatalog = MainActor.assumeIsolated { BlogCatalog() }

    @Published private(set) var posts: [Post] = []

    private let provider: any DataProviding

    init(provider: any DataProviding = BundledDataProvider()) {
        self.provider = provider
        posts = BundledDataProvider.syncPosts()
    }

    func refetch() async {
        do {
            posts = try await provider.posts()
        } catch {
        }
    }
}