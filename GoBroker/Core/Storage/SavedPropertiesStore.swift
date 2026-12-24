import Foundation
import Combine

@MainActor
final class SavedPropertiesStore: ObservableObject {
    @Published private(set) var ids: Set<String>
    private let defaults: UserDefaults
    private let storageKey = "savedPropertyIDs"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.ids = Set(defaults.stringArray(forKey: storageKey) ?? [])
    }

    func contains(_ id: String) -> Bool { ids.contains(id) }

    func toggle(_ id: String) {
        if ids.contains(id) {
            ids.remove(id)
        } else {
            ids.insert(id)
        }
        defaults.set(Array(ids), forKey: storageKey)
    }
}
