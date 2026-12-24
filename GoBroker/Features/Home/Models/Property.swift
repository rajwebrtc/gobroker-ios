import Foundation

struct Property: Identifiable, Hashable {
    enum ListingType: String, CaseIterable, Identifiable {
        case buy = "Buy"
        case rent = "Rent"
        var id: String { rawValue }
    }

    let id: String
    let title: String
    let locality: String
    let type: ListingType
    let price: String
    let about: String
}
