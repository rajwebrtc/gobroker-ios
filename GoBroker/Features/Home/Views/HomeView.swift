import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var container: AppContainer
    @EnvironmentObject private var authStore: AuthStore
    @EnvironmentObject private var savedStore: SavedPropertiesStore
    @StateObject private var viewModel: HomeViewModel

    init(repository: PropertyRepository) {
        _viewModel = StateObject(wrappedValue: HomeViewModel(repository: repository))
    }

    private var visibleProperties: [Property] {
        let results = viewModel.filteredProperties
        if viewModel.selectedFilter == .saved {
            return results.filter { savedStore.contains($0.id) }
        }
        return results
    }

    var body: some View {
        NavigationStack {
            VStack {
                Picker("Filter", selection: $viewModel.selectedFilter) {
                    ForEach(HomeViewModel.Filter.allCases) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                List(visibleProperties) { property in
                    NavigationLink {
                        PropertyDetailView(property: property)
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(property.price).font(.headline).foregroundStyle(.blue)
                            Text("\(property.title) · \(property.type.rawValue)")
                            Text(property.locality).foregroundStyle(.secondary)
                        }
                    }
                }
                .overlay {
                    if visibleProperties.isEmpty {
                        ContentUnavailableView("No properties found",
                                               systemImage: "house",
                                               description: Text("Try another search or filter."))
                    }
                }
            }
            .navigationTitle("Find your next home")
            .searchable(text: $viewModel.searchText, prompt: "Search by city or locality")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Log out") { authStore.signOut() }
                }
            }
            .task { await viewModel.load() }
        }
    }
}
