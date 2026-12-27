import SwiftUI

struct BackendTestView: View {
    @State private var userId = ""
    @State private var searchEmail = ""
    @State private var users: [AppUser] = []
    @State private var result = "Tap a button to test the server."
    @State private var loading = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(AppEnvironment.baseURL)
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                Button("1. Send test user") { createTestUser() }
                    .buttonStyle(.borderedProminent)
                    .disabled(loading)

                Text("2. Read a user by id")
                    .font(.headline)
                TextField("Paste a user id", text: $userId)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)
                Button("Get user") { loadUser() }
                    .buttonStyle(.bordered)
                    .disabled(loading || userId.isEmpty)

                Text("3. Search by email")
                    .font(.headline)
                TextField("Email to search", text: $searchEmail)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)
                Button("Search") { searchUsers() }
                    .buttonStyle(.bordered)
                    .disabled(loading || searchEmail.isEmpty)

                ForEach(users) { user in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(user.firstName) \(user.lastName)")
                            .font(.title3.bold())
                        Text(user.email)
                        Text(user.mobile)
                        Text("Role: \(user.role)  ·  Status: \(user.status)")
                            .foregroundStyle(.secondary)
                        Text("id: \(user.id)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .textSelection(.enabled)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                Text(result)
                    .textSelection(.enabled)
            }
            .padding(24)
        }
        .navigationTitle("Backend test")
        .navigationBarTitleDisplayMode(.inline)
    }

    func createTestUser() {
        loading = true
        let number = Int.random(in: 1000...9999)
        let body = CreateUserRequest(
            firstName: "Test",
            lastName: "User",
            email: "test\(number)@example.com",
            mobile: "9" + String(Int.random(in: 100_000_000...999_999_999))
        )
        Task {
            do {
                result = "Created. Server reply:\n" + (try await UserService.createUser(body))
            } catch {
                result = "Error: " + error.localizedDescription
            }
            loading = false
        }
    }

    func loadUser() {
        loading = true
        users = []
        Task {
            do {
                let user = try await UserService.getUser(id: userId.trimmingCharacters(in: .whitespaces))
                users = [user]
                result = "User loaded."
            } catch {
                result = "Error: " + error.localizedDescription
            }
            loading = false
        }
    }

    func searchUsers() {
        loading = true
        users = []
        Task {
            do {
                let found = try await UserService.searchUser(email: searchEmail.trimmingCharacters(in: .whitespaces))
                users = found
                result = found.isEmpty ? "No users found." : "Found \(found.count) user(s)."
            } catch {
                result = "Error: " + error.localizedDescription
            }
            loading = false
        }
    }
}
