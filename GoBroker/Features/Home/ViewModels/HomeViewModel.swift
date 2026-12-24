import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    enum Filter: String, CaseIterable, Identifiable {
        case all = "All"
        case buy = "Buy"
        case rent = "Rent"
        case saved = "Saved"
        var id: String { rawValue }
    }

    @Published var searchText = ""
    @Published var selectedFilter: Filter = .all
    @Published private(set) var properties: [Property] = []

    private let repository: PropertyRepository

    init(repository: PropertyRepository) { self.repository = repository }

    var filteredProperties: [Property] {
        properties.filter { property in
            let matchesSearch = searchText.isEmpty ||
                property.locality.localizedCaseInsensitiveContains(searchText) ||
                property.title.localizedCaseInsensitiveContains(searchText)
            let matchesFilter: Bool
            switch selectedFilter {
            case .all: matchesFilter = true
            case .buy: matchesFilter = property.type == .buy
            case .rent: matchesFilter = property.type == .rent
            case .saved: matchesFilter = true // Saved filtering is applied by the view using SavedPropertiesStore.
            }
            return matchesSearch && matchesFilter
        }
    }

    func load() async {
        do { properties = try await repository.fetchProperties() }
        catch { properties = [] }
    }
}
