
import SwiftUI
import Combine

final class AuthStore: ObservableObject {

    @Published var signedIn: Bool =
        TokenStore.getAccessToken() != nil

    // Existing login support
    func signIn(token: String) {
        KeychainHelper.save(token, for: "accessToken")
        signedIn = true
    }

    // New login support with both tokens
    func signIn(tokens: TokenModel) {
        TokenStore.saveTokens(tokens)
        signedIn = true
    }

    func signOut() {
        TokenStore.clearTokens()
        signedIn = false
    }
}
