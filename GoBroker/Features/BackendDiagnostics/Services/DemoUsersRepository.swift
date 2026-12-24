import Foundation

protocol DemoUsersRepository {
    func fetchUsers() async throws -> [DemoUser]
}

struct RemoteDemoUsersRepository: DemoUsersRepository {
    let apiClient: APIClientProtocol

    func fetchUsers() async throws -> [DemoUser] {
        try await apiClient.send(APIEndpoint(path: "users"), responseType: [DemoUser].self)
    }
}
