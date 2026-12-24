import SwiftUI

@main
struct GoBrokerApp: App {
    @StateObject private var container = AppContainer()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(container.authStore)
                .environmentObject(container.savedPropertiesStore)
                .environmentObject(container)
        }
    }
}

struct RootView: View {
    @EnvironmentObject private var authStore: AuthStore
    @EnvironmentObject private var container: AppContainer

    var body: some View {
        Group {
            if authStore.isSignedIn {
                HomeView(repository: container.propertyRepository)
            } else {
                NavigationStack {
                    LoginView(authService: container.authService, authStore: authStore)
                }
            }
        }
    }
}
