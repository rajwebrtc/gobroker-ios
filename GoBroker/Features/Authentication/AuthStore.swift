import Foundation
import Combine

@MainActor
final class AuthStore: ObservableObject {
    @Published private(set) var isSignedIn: Bool
    private let tokenStore: TokenStoring

    init(tokenStore: TokenStoring) {
        self.tokenStore = tokenStore
        self.isSignedIn = tokenStore.readAccessToken() != nil
    }

    func signIn(token: String) {
        tokenStore.saveAccessToken(token)
        isSignedIn = true
    }

    func signOut() {
        tokenStore.deleteAccessToken()
        isSignedIn = false
    }
}
