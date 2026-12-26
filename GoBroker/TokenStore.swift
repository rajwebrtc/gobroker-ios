
import Foundation

enum TokenStore {

    private static let accessTokenKey = "accessToken"
    private static let refreshTokenKey = "refreshToken"

    static func saveTokens(_ tokens: TokenModel) {
        KeychainHelper.save(
            tokens.accessToken,
            for: accessTokenKey
        )

        KeychainHelper.save(
            tokens.refreshToken,
            for: refreshTokenKey
        )
    }

    static func getAccessToken() -> String? {
        return KeychainHelper.read(accessTokenKey)
    }

    static func getRefreshToken() -> String? {
        return KeychainHelper.read(refreshTokenKey)
    }

    static func clearTokens() {
        KeychainHelper.delete(accessTokenKey)
        KeychainHelper.delete(refreshTokenKey)
    }
}
