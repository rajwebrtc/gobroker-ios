import Foundation

protocol AuthServicing {
    func sendOTP(to mobile: String) async throws
    func verifyOTP(_ otp: String) async throws -> String
    func login(email: String, password: String) async throws -> String
    func register(name: String, email: String, password: String, role: Role) async throws -> String
    func requestPasswordReset(email: String) async throws
}
