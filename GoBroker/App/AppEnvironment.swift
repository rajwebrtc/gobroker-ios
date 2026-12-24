import Foundation

enum AppEnvironment {
    case development
    case staging
    case production

    static let current: AppEnvironment = {
        #if DEBUG
        return .development
        #else
        return .production
        #endif
    }()

    /// JSONPlaceholder is a connectivity/demo API, not the GoBroker backend.
    static var baseURL: URL {
        switch current {
        case .development:
            return URL(string: "https://jsonplaceholder.typicode.com")!
        case .staging:
            return URL(string: "https://jsonplaceholder.typicode.com")! // replace with the real staging URL
        case .production:
            return URL(string: "https://jsonplaceholder.typicode.com")! // replace with the real production URL
        }
    }
}
