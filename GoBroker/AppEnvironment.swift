import Foundation

enum AppEnvironment {
    static var baseURL: String {
        guard let value = Bundle.main.object(forInfoDictionaryKey: "BASE_URL") as? String,
              !value.isEmpty,
              URL(string: value) != nil else {
            fatalError("BASE_URL is missing or invalid. Check the xcconfig and Info.plist.")
        }
        print("Using base URL:", value)   // temporary, remove later
        return value
    }
}
