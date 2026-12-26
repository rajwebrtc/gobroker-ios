
import SwiftUI

struct TokenTestView: View {

    @State private var result = "Not tested"

    var body: some View {
        VStack(spacing: 20) {

            Text("Token Storage Test")
                .font(.title2.bold())

            Text(result)
                .multilineTextAlignment(.center)

            Button("Test Token Storage") {

                let tokens = TokenModel(
                    accessToken: "test-access-123",
                    refreshToken: "test-refresh-456"
                )

                TokenStore.saveTokens(tokens)

                let access = TokenStore.getAccessToken()
                let refresh = TokenStore.getRefreshToken()

                if access == tokens.accessToken &&
                   refresh == tokens.refreshToken {

                    result = "Success: Both tokens saved and retrieved."
                } else {
                    result = "Failed: Token storage check failed."
                }
            }

            Button("Clear Tokens") {
                TokenStore.clearTokens()
                result = "Tokens cleared."
            }
        }
        .padding()
    }
}
