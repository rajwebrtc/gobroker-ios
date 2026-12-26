import Foundation

struct AppUser: Codable, Identifiable {
    let id: String
    let firstName: String
    let lastName: String
    let email: String
    let mobile: String
    let role: String
    let status: String
    let createdAt: String?
    let updatedAt: String?
}
