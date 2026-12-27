import SwiftUI
import GoogleSignIn

@main
struct GoBrokerApp: App {
    @StateObject private var auth = AuthStore()
    @StateObject private var saved = SavedStore()
    @StateObject private var properties = PropertyStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(auth)
                .environmentObject(saved)
                .environmentObject(properties)
                .onOpenURL { url in
                    GIDSignIn.sharedInstance.handle(url)
                }
        }
    }
}

struct RootView: View {
    @EnvironmentObject var auth: AuthStore

    var body: some View {
        if auth.signedIn {
            MainTabView()
        } else {
            NavigationStack { LoginView() }
        }
    }
}

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            ProfileView()
                .tabItem {
                    Label("Me", systemImage: "person.crop.circle")
                }
        }
    }
}
