import Foundation
import Combine

/// Composition root: create application dependencies in one place.
@MainActor
final class AppContainer: ObservableObject {
    let authStore: AuthStore
    let savedPropertiesStore: SavedPropertiesStore
    let authService: AuthServicing
    let propertyRepository: PropertyRepository
    let demoUsersRepository: DemoUsersRepository

    init() {
        let tokenStore = KeychainTokenStore()
        let authService = DemoAuthService()
        let apiClient = APIClient(baseURL: AppEnvironment.baseURL)

        self.authService = authService
        self.authStore = AuthStore(tokenStore: tokenStore)
        self.savedPropertiesStore = SavedPropertiesStore()
        self.propertyRepository = SamplePropertyRepository()
        self.demoUsersRepository = RemoteDemoUsersRepository(apiClient: apiClient)
    }
}
