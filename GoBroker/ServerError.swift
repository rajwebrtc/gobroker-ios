import Foundation

struct ServerError: Codable {
    let timestamp: String?
    let status: Int?
    let error: String?
    let message: String?
    let path: String?
    let validationErrors: [String: String]?
}
