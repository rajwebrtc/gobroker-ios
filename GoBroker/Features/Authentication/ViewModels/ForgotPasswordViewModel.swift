import Foundation
import Combine

@MainActor
final class ForgotPasswordViewModel: ObservableObject {
    @Published var email = ""
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    @Published var didRequestReset = false

    private let authService: AuthServicing

    init(authService: AuthServicing) { self.authService = authService }

    func submit() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            try await authService.requestPasswordReset(email: email)
            didRequestReset = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
