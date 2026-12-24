import Foundation
import Combine

@MainActor
final class LoginViewModel: ObservableObject {
    enum LoginMethod: Int, CaseIterable { case mobileOTP, emailPassword }

    @Published var method: LoginMethod = .mobileOTP
    @Published var mobile = ""
    @Published var email = ""
    @Published var password = ""
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    @Published var shouldShowOTP = false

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
            switch method {
            case .mobileOTP:
                try await authService.sendOTP(to: mobile)
                shouldShowOTP = true
            case .emailPassword:
                let token = try await authService.login(email: email, password: password)
                authStore.signIn(token: token)
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
