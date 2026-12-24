import Foundation

protocol TokenStoring {
    func readAccessToken() -> String?
    func saveAccessToken(_ token: String)
    func deleteAccessToken()
}
