import Foundation

struct CreateUserRequest: Codable {
    let firstName: String
    let lastName: String
    let email: String
    let mobile: String
}
