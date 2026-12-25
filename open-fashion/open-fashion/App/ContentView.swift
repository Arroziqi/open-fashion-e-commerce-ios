//
//  ContentView.swift
//  open-fashion
//

import SwiftUI

struct ContentView: View {
    @State private var path = NavigationPath()
    @State private var showMenu = false
    @StateObject private var cart = CartStore.shared

    private var navigation: AppNavigation {
        AppNavigation(
            isMenuOpen: showMenu,
            openMenu: { withAnimation { showMenu.toggle() } },
            goHome: { popToRoot() },
            openSearch: { withAnimation { showMenu = false }; path.append(AppRoute.search) },
            openCart: { withAnimation { showMenu = false }; path.append(AppRoute.cart) },
            openProduct: { path.append(AppRoute.productDetail($0)) },
            openProductGallery: { path.append(AppRoute.productDetailGallery($0)) },
            openCategory: { path.append(AppRoute.category(.grid)) },
            openPost: { path.append(AppRoute.blogPost($0)) },
            openRoute: { path.append($0) }
        )
    }

    var body: some View {
        MenuDrawer(isPresented: showMenu, onClose: closeMenu, onSelect: handleMenuSelection) {
            NavigationStack(path: $path) {
                HomeView()
                    .navigationDestination(for: AppRoute.self) { route in
                        destination(for: route)
                    }
            }
            .environmentObject(cart)
            .environment(\.appNavigation, navigation)
        }
    }

    private func closeMenu() {
        withAnimation { showMenu = false }
    }

    private func handleMenuSelection(_ route: AppRoute) {
        closeMenu()
        if route == .home {
            popToRoot()
        } else {
            path.append(route)
        }
    }

    @ViewBuilder
    private func destination(for route: AppRoute) -> some View {
        switch route {
        case .home:
            HomeView()
        case .menu:
            MenuView(onSelect: { path.append($0) })
        case .cart:
            CartView(onCheckout: { path.append(AppRoute.checkout) },
                     onStartShopping: { popToRoot() })
        case .search:
            SearchView()
        case .category(let mode):
            CategoryView(initialMode: mode)
        case .productDetail(let product):
            ProductDetailView(product: product)
        case .productDetailGallery(let product):
            ProductDetailView(product: product, layout: .gallery)
        case .checkout:
            CheckoutView(onPay: { receipt in
                // Replace the stack so going back never returns to a paid checkout.
                path = NavigationPath([AppRoute.paymentSuccess(receipt)])
            })
        case .paymentSuccess(let receipt):
            PaymentSuccessView(receipt: receipt, onDone: { popToRoot() })
        case .blogList:
            BlogListView()
        case .blogGrid:
            BlogListView()
        case .blogPost(let post):
            BlogPostView(post: post)
        case .ourStory:
            OurStoryView()
        case .contact:
            ContactView()
        case .addAddress:
            AddAddressView()
        case .addCard:
            AddCardView()
        case .profile:
            ProfileView()
        case .notFound:
            NotFoundView(onBackHome: { popToRoot() })
        case .video:
            StubFeatureView(title: "Video")
        case .designSystem:
            DesignSystemPreview()
        }
    }

    private func popToRoot() {
        path = NavigationPath()
    }
}

#Preview {
    ContentView()
}