import Foundation

struct DemoUser: Decodable, Identifiable {
    let id: Int
    let name: String
    let username: String
    let email: String
}
