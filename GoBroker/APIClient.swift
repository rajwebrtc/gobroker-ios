import Foundation

struct AuthProvider: Codable, Identifiable {
    let id: String
    let userId: String
    let provider: String
    let email: String
    let active: Bool
}

enum APIClient {

    // MARK: - GET USERS API

    static func getUsers() async throws -> String {

        let endpoint = "\(APIConfig.baseURL)/v1/users"

        guard let url = URL(string: endpoint) else {
            throw AuthError(message: "Invalid API URL")
        }

        let (data, _) = try await authenticatedRequest(
            url: url,
            method: "GET"
        )

        return String(decoding: data, as: UTF8.self)
    }



    // MARK: - POST API

   
    static func createProvider() async throws -> String {

        let endpoint = "\(APIConfig.baseURL)/auth-providers"

        guard let url = URL(string: endpoint) else {
            throw AuthError(message: "Invalid API URL")
        }

        let body: [String: String] = [
            "provider": "google",
            "email": "test@gmail.com"
        ]

        let bodyData = try JSONSerialization.data(
            withJSONObject: body
        )

        let (data, _) = try await authenticatedRequest(
            url: url,
            method: "POST",
            body: bodyData
        )

        return String(decoding: data, as: UTF8.self)
    }

    
    // MARK: - PUT API

    static func updateProvider(
        userId: String,
        provider: String,
        email: String
    ) async throws -> String {

        // API endpoint (replace when backend endpoint arrives)
        let endpoint = "\(APIConfig.baseURL)/auth-providers/\(userId)"

        guard let url = URL(string: endpoint) else {
            throw AuthError(message: "Invalid API URL")
        }

        // Create request
        var request = URLRequest(url: url)

        // HTTP method
        request.httpMethod = "PUT"

        // Headers
        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        // Request body
        let body: [String: String] = [
            "provider": provider,
            "email": email
        ]

        request.httpBody = try JSONSerialization.data(
            withJSONObject: body
        )

        // Send request
        let (data, response) = try await URLSession.shared.data(for: request)

        // Check response
        guard let httpResponse = response as? HTTPURLResponse else {
            throw AuthError(message: "Invalid server response")
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw AuthError(
                message: "PUT request failed: \(httpResponse.statusCode)"
            )
        }

        // Return response
        return String(decoding: data, as: UTF8.self)
    }
    
    
    // MARK: - Authenticated Request

    static func authenticatedRequest(
        url: URL,
        method: String = "GET",
        body: Data? = nil
    ) async throws -> (Data, HTTPURLResponse) {

        guard let accessToken = TokenStore.getAccessToken() else {
            throw AuthError(message: "Access token not found. Please login.")
        }

        var request = URLRequest(url: url)

        request.httpMethod = method

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        request.setValue(
            "Bearer \(accessToken)",
            forHTTPHeaderField: "Authorization"
        )

        request.httpBody = body

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw AuthError(message: "Invalid server response")
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw AuthError(
                message: "Request failed: \(httpResponse.statusCode)"
            )
        }

        return (data, httpResponse)
    }

}
