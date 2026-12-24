import Foundation
import Combine

@MainActor
final class SignUpViewModel: ObservableObject {
    @Published var name = ""
    @Published var email = ""
    @Published var password = ""
    @Published var role: Role = .buyer
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?

    private let authService: AuthServicing
    private let authStore: AuthStore

    init(authService: AuthServicing, authStore: AuthStore) {
        self.authService = authService
        self.authStore = authStore
    }

    func submit() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            let token = try await authService.register(name: name, email: email, password: password, role: role)
            authStore.signIn(token: token)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
