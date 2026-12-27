import Foundation

struct CreateUserRequest: Codable {
    let firstName: String
    let lastName: String
    let email: String
    let mobile: String

    // Temporary: the server demands these two. They should be set on the server later.
    var role: String = "USER"
    var status: String = "ACTIVE"
}
