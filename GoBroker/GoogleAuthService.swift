import UIKit
import GoogleSignIn

@MainActor
enum GoogleAuthService {

    // Opens Google's sign-in window. Returns the ID token, or nil if the user cancelled.
    static func signIn() async throws -> String? {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let root = scene.windows.first?.rootViewController else {
            throw AuthError(message: "Cannot open Google sign-in")
        }

        do {
            let result = try await GIDSignIn.sharedInstance.signIn(withPresenting: root)
            guard let token = result.user.idToken?.tokenString else {
                throw AuthError(message: "Google did not return a token")
            }
            return token
        } catch {
            if (error as NSError).code == GIDSignInError.canceled.rawValue {
                return nil
            }
            throw error
        }
    }
}
