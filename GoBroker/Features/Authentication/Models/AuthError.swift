import Foundation

struct AuthError: LocalizedError {
    let message: String
    var errorDescription: String? { message }
}
