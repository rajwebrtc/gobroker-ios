import SwiftUI
import PhotosUI

struct PostPropertyView: View {
    @EnvironmentObject var store: PropertyStore
    @Environment(\.dismiss) var dismiss

    @State private var type = "Rent"
    @State private var title = ""
    @State private var locality = ""
    @State private var price = ""
    @State private var about = ""
    @State private var pickerItem: PhotosPickerItem?
    @State private var photoData: Data?
    @State private var errorText = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Listing type") {
                    Picker("Type", selection: $type) {
                        Text("Rent out").tag("Rent")
                        Text("Sell").tag("Buy")
                    }
                    .pickerStyle(.segmented)
                }

                Section("Details") {
                    TextField("Title, e.g. 2 BHK Apartment", text: $title)
                    TextField("Locality, City", text: $locality)
                    TextField("Price in ₹", text: $price)
                        .keyboardType(.numberPad)
                    TextField("Description", text: $about, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section("Photo") {
                    PhotosPicker(selection: $pickerItem, matching: .images) {
                        Label(photoData == nil ? "Add photo" : "Change photo", systemImage: "photo")
                    }
                    if let data = photoData, let image = UIImage(data: data) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 180)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }

                if !errorText.isEmpty {
                    Section {
                        Text(errorText).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Post Property")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Submit", action: submit)
                }
            }
            .onChange(of: pickerItem) { _, newItem in
                Task {
                    photoData = try? await newItem?.loadTransferable(type: Data.self)
                }
            }
        }
    }

    func submit() {
        errorText = ""

        let cleanTitle = title.trimmingCharacters(in: .whitespaces)
        let cleanLocality = locality.trimmingCharacters(in: .whitespaces)

        guard !cleanTitle.isEmpty, !cleanLocality.isEmpty, let amount = Int(price), amount > 0 else {
            errorText = "Enter a title, locality and a valid price"
            return
        }

        let formatted = "₹" + amount.formatted()
        let property = Property(
            id: UUID().uuidString,
            title: cleanTitle,
            locality: cleanLocality,
            type: type,
            price: type == "Rent" ? formatted + "/month" : formatted,
            about: about.isEmpty ? "Pending approval." : "Pending approval. " + about,
            photoData: photoData
        )
        store.add(property)
        dismiss()
    }
}
