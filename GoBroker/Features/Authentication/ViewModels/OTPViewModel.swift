import Foundation
import Combine

@MainActor
final class OTPViewModel: ObservableObject {
    let mobile: String
    @Published var otp = ""
    @Published private(set) var secondsRemaining = 30
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?

    private let authService: AuthServicing
    private let authStore: AuthStore
    private var countdownTask: Task<Void, Never>?

    init(mobile: String, authService: AuthServicing, authStore: AuthStore) {
        self.mobile = mobile
        self.authService = authService
        self.authStore = authStore
        startCountdown()
    }

    var canVerify: Bool { otp.count == 6 && !isLoading }

    func verify() async {
        guard canVerify else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            let token = try await authService.verifyOTP(otp)
            authStore.signIn(token: token)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func resend() async {
        guard secondsRemaining == 0 else { return }
        errorMessage = nil
        do {
            try await authService.sendOTP(to: mobile)
            otp = ""
            startCountdown()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func startCountdown() {
        countdownTask?.cancel()
        secondsRemaining = 30
        countdownTask = Task {
            while secondsRemaining > 0 && !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                if !Task.isCancelled { secondsRemaining -= 1 }
            }
        }
    }

    deinit { countdownTask?.cancel() }
}
