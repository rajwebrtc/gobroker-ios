import Foundation

protocol PropertyRepository {
    func fetchProperties() async throws -> [Property]
}

struct SamplePropertyRepository: PropertyRepository {
    func fetchProperties() async throws -> [Property] {
        [
            Property(id: "1", title: "2 BHK Apartment", locality: "Kharadi, Pune",
                     type: .rent, price: "₹28,000/month", about: "Semi-furnished flat with parking."),
            Property(id: "2", title: "3 BHK Flat", locality: "Baner, Pune",
                     type: .buy, price: "₹1.35 Cr", about: "Spacious flat near the main road."),
            Property(id: "3", title: "1 BHK Apartment", locality: "Nerul, Navi Mumbai",
                     type: .rent, price: "₹18,000/month", about: "Close to the railway station.")
        ]
    }
}
