import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var auth: AuthStore
    @EnvironmentObject var saved: SavedStore
    @EnvironmentObject var store: PropertyStore

    @State private var showLogoutConfirm = false

    // Demo values until the backend returns the real signed-in user.
    private let name = "Demo User"
    private let email = "test@gobroker.in"

    var version: String {
        let short = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
        return "\(short) (\(build))"
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 16) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 56))
                            .foregroundStyle(.blue)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(name).font(.headline)
                            Text(email).foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }

                Section("Activity") {
                    LabeledContent("Saved properties", value: "\(saved.ids.count)")
                    LabeledContent("Properties in list", value: "\(store.items.count)")
                }

                Section("App") {
                    LabeledContent("Version", value: version)
                    #if DEBUG
                    LabeledContent("Server", value: AppEnvironment.baseURL)
                    #endif
                }

                Section {
                    Button("Log out", role: .destructive) {
                        showLogoutConfirm = true
                    }
                }
            }
            .navigationTitle("Me")
            .confirmationDialog("Log out of GoBroker?", isPresented: $showLogoutConfirm, titleVisibility: .visible) {
                Button("Log out", role: .destructive) { auth.signOut() }
                Button("Cancel", role: .cancel) {}
            }
        }
    }
}
