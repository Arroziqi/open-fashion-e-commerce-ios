import SwiftUI

// MARK: - Previews

#Preview("Profile") {
    NavigationStack {
        ProfileView()
    }
    .environment(\.appNavigation, AppNavigation())
}
