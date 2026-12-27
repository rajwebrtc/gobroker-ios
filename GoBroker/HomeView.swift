import SwiftUI

struct HomeView: View {
    @EnvironmentObject var saved: SavedStore
    @EnvironmentObject var store: PropertyStore

    @State private var query = ""
    @State private var filter = "All"
    @State private var showPost = false

    let filters = ["All", "Buy", "Rent", "Saved"]

    var results: [Property] {
        store.items.filter { p in
            let matchesSearch = query.isEmpty || p.locality.localizedCaseInsensitiveContains(query)
            let matchesFilter: Bool
            switch filter {
            case "Saved": matchesFilter = saved.contains(p.id)
            case "All": matchesFilter = true
            default: matchesFilter = (p.type == filter)
            }
            return matchesSearch && matchesFilter
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Filter", selection: $filter) {
                    ForEach(filters, id: \.self) { Text($0) }
                }
                .pickerStyle(.segmented)
                .padding()

                if results.isEmpty {
                    emptyState
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(results) { p in
                                NavigationLink {
                                    PropertyDetailView(property: p)
                                } label: {
                                    PropertyCard(property: p, isSaved: saved.contains(p.id))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom)
                    }
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Find your next home")
            .searchable(text: $query, prompt: "Search by city or locality")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showPost = true
                    } label: {
                        Label("Post property", systemImage: "plus.circle.fill")
                    }
                }
            }
            .sheet(isPresented: $showPost) {
                PostPropertyView()
            }
        }
    }

    @ViewBuilder
    private var emptyState: some View {
        if !query.isEmpty {
            ContentUnavailableView.search(text: query)
        } else if filter == "Saved" {
            ContentUnavailableView(
                "No saved properties",
                systemImage: "heart",
                description: Text("Tap the heart on a property to save it here.")
            )
        } else {
            ContentUnavailableView(
                "No properties yet",
                systemImage: "house",
                description: Text("Tap + to post the first one.")
            )
        }
    }
}

struct PropertyDetailView: View {
    @EnvironmentObject var saved: SavedStore
    let property: Property

    @State private var message = ""
    @State private var showSent = false
    @State private var showShort = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                if let data = property.photoData, let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 220)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                Text(property.price)
                    .font(.largeTitle.bold())
                    .foregroundStyle(.blue)
                Text(property.title).font(.title2)
                Text(property.locality).foregroundStyle(.secondary)
                Text(property.about)

                Button {
                    saved.toggle(property.id)
                } label: {
                    Label(saved.contains(property.id) ? "Saved" : "Save",
                          systemImage: saved.contains(property.id) ? "heart.fill" : "heart")
                }
                .buttonStyle(.bordered)

                TextField("Hi, I'm interested in this property", text: $message, axis: .vertical)
                    .lineLimit(3...5)
                    .textFieldStyle(.roundedBorder)

                Button("Send enquiry") {
                    if message.trimmingCharacters(in: .whitespaces).count < 10 {
                        showShort = true
                    } else {
                        showSent = true
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(24)
        }
        .navigationBarTitleDisplayMode(.inline)
        .alert("Enquiry sent", isPresented: $showSent) {
            Button("OK", role: .cancel) { message = "" }
        } message: {
            Text("This is a demo, so the owner is not notified yet.")
        }
        .alert("Message too short", isPresented: $showShort) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Write at least 10 characters.")
        }
    }
}
