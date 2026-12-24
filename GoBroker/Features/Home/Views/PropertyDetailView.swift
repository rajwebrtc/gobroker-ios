import SwiftUI

struct PropertyDetailView: View {
    @EnvironmentObject private var savedStore: SavedPropertiesStore
    let property: Property

    @State private var enquiryMessage = ""
    @State private var showSentAlert = false
    @State private var showValidationAlert = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(property.price).font(.largeTitle.bold()).foregroundStyle(.blue)
                Text(property.title).font(.title2)
                Text(property.locality).foregroundStyle(.secondary)
                Text(property.about)

                Button {
                    savedStore.toggle(property.id)
                } label: {
                    Label(savedStore.contains(property.id) ? "Saved" : "Save",
                          systemImage: savedStore.contains(property.id) ? "heart.fill" : "heart")
                }
                .buttonStyle(.bordered)

                TextField("Hi, I'm interested in this property", text: $enquiryMessage, axis: .vertical)
                    .lineLimit(3...5).textFieldStyle(.roundedBorder)

                Button("Send enquiry") {
                    if enquiryMessage.trimmingCharacters(in: .whitespacesAndNewlines).count < 10 {
                        showValidationAlert = true
                    } else {
                        showSentAlert = true
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(24)
        }
        .navigationBarTitleDisplayMode(.inline)
        .alert("Enquiry sent", isPresented: $showSentAlert) {
            Button("OK", role: .cancel) { enquiryMessage = "" }
        } message: {
            Text("This is a demo; the property owner is not notified yet.")
        }
        .alert("Message too short", isPresented: $showValidationAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Write at least 10 characters.")
        }
    }
}
