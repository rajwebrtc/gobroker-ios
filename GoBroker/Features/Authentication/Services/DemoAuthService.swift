import Foundation

/// Temporary local/demo authentication. Replace with a real backend implementation.
struct DemoAuthService: AuthServicing {
    func sendOTP(to mobile: String) async throws {
        try await Task.sleep(for: .milliseconds(350))
        guard mobile.range(of: "^[6-9][0-9]{9}$", options: .regularExpression) != nil else {
            throw AuthError(message: "Enter a valid 10-digit mobile number.")
        }
    }

    func verifyOTP(_ otp: String) async throws -> String {
        try await Task.sleep(for: .milliseconds(350))
        guard otp == "123456" else { throw AuthError(message: "Incorrect demo OTP. Use 123456.") }
        return "demo-access-token"
    }

    func login(email: String, password: String) async throws -> String {
        try await Task.sleep(for: .milliseconds(350))
        guard email.lowercased() == "test@gobroker.in", password == "Test@1234" else {
            throw AuthError(message: "Incorrect demo credentials. Use test@gobroker.in / Test@1234.")
        }
        return "demo-access-token"
    }

    func register(name: String, email: String, password: String, role: Role) async throws -> String {
        try await Task.sleep(for: .milliseconds(350))
        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw AuthError(message: "Enter your name.")
        }
        guard email.range(of: #"^\S+@\S+\.\S+$"#, options: .regularExpression) != nil else {
            throw AuthError(message: "Enter a valid email.")
        }
        guard password.count >= 8 else { throw AuthError(message: "Password needs at least 8 characters.") }
        return "demo-access-token"
    }

    func requestPasswordReset(email: String) async throws {
        try await Task.sleep(for: .milliseconds(350))
        guard email.range(of: #"^\S+@\S+\.\S+$"#, options: .regularExpression) != nil else {
            throw AuthError(message: "Enter a valid email.")
        }
    }
}
