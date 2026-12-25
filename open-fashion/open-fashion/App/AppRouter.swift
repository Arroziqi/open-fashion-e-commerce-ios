import SwiftUI

enum CategoryMode: String, Hashable {
    case grid = "Grid"
    case full = "Full"
    case list = "List"
}

enum AppRoute: Hashable {
    case home
    case menu
    case cart
    case search
    case category(CategoryMode)
    case productDetail(Product)
    case productDetailGallery(Product)
    case checkout
    case paymentSuccess(OrderReceipt)
    case blogList
    case blogGrid
    case blogPost(Post)
    case ourStory
    case contact
    case addAddress
    case addCard
    case profile
    case notFound
    case video
    case designSystem
}

struct AppNavigation {
    var isMenuOpen: Bool = false
    var openMenu: () -> Void = {}
    var goHome: () -> Void = {}
    var openSearch: () -> Void = {}
    var openCart: () -> Void = {}
    var openProduct: (Product) -> Void = { _ in }
    var openProductGallery: (Product) -> Void = { _ in }
    var openCategory: () -> Void = {}
    var openPost: (Post) -> Void = { _ in }
    var openRoute: (AppRoute) -> Void = { _ in }
}

private struct AppNavigationKey: EnvironmentKey {
    static let defaultValue = AppNavigation()
}

extension EnvironmentValues {
    var appNavigation: AppNavigation {
        get { self[AppNavigationKey.self] }
        set { self[AppNavigationKey.self] = newValue }
    }
}