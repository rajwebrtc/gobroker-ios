import Foundation

enum UserService {

    // Sends a new user to the server. Returns the server's reply as text for now.
    static func createUser(_ body: CreateUserRequest) async throws -> String {
        let data = try await send(path: "/api/v1/users/createUser", method: "POST", body: body)
        return String(data: data, encoding: .utf8) ?? ""
    }

    // Reads one user by id.
    static func getUser(id: String) async throws -> AppUser {
        let data = try await send(path: "/api/v1/users/\(id)", method: "GET", body: nil as CreateUserRequest?)
        return try JSONDecoder().decode(AppUser.self, from: data)
    }

    // Finds users by email. The server returns a list, even for one match.
    static func searchUser(email: String) async throws -> [AppUser] {
        var components = URLComponents(string: APIConfig.baseURL + "/api/v1/users/search")
        components?.queryItems = [URLQueryItem(name: "email", value: email)]

        guard let url = components?.url else {
            throw AuthError(message: "Bad URL")
        }
        let data = try await send(url: url, method: "GET", body: nil as CreateUserRequest?)
        return try JSONDecoder().decode([AppUser].self, from: data)
    }
    // Builds the full address from the base URL and a path, then sends.
    private static func send<Body: Encodable>(path: String, method: String, body: Body?) async throws -> Data {
        guard let url = URL(string: APIConfig.baseURL + path) else {
            throw AuthError(message: "Bad URL")
        }
        return try await send(url: url, method: method, body: body)
    }

    // The one place that actually sends the request.
    private static func send<Body: Encodable>(url: URL, method: String, body: Body?) async throws -> Data {
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        if let body {
            request.httpBody = try JSONEncoder().encode(body)
        }

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse else {
            throw AuthError(message: "No response from server")
        }

        guard (200...299).contains(http.statusCode) else {
            if let serverError = try? JSONDecoder().decode(ServerError.self, from: data),
               let message = serverError.message {
                throw AuthError(message: message)
            }
            throw AuthError(message: "Request failed (\(http.statusCode))")
        }
        return data
    }
}
