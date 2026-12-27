import SwiftUI

struct PropertyCard: View {
    let property: Property
    let isSaved: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            photo
                .frame(height: 160)
                .frame(maxWidth: .infinity)
                .clipped()
                .overlay(alignment: .topLeading) {
                    Text(property.type == "Rent" ? "For Rent" : "For Sale")
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())
                        .padding(10)
                }
                .overlay(alignment: .topTrailing) {
                    if isSaved {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.red)
                            .padding(8)
                            .background(.ultraThinMaterial)
                            .clipShape(Circle())
                            .padding(10)
                    }
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(property.price)
                    .font(.title3.bold())
                    .foregroundStyle(.blue)
                Text(property.title)
                    .font(.headline)
                Label(property.locality, systemImage: "mappin.and.ellipse")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    @ViewBuilder
    private var photo: some View {
        if let data = property.photoData, let image = UIImage(data: data) {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
        } else {
            ZStack {
                Color.blue.opacity(0.1)
                Image(systemName: "house.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.blue.opacity(0.5))
            }
        }
    }
}
