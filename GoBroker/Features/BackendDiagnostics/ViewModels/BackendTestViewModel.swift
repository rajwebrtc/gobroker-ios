import Foundation
import Combine

@MainActor
final class BackendTestViewModel: ObservableObject {
    @Published private(set) var users: [DemoUser] = []
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?

    private let repository: DemoUsersRepository

    init(repository: DemoUsersRepository) { self.repository = repository }

    func load() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do { users = try await repository.fetchUsers() }
        catch { errorMessage = error.localizedDescription }
    }
}
