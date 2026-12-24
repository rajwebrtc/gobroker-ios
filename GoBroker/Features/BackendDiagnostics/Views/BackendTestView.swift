import SwiftUI

struct BackendTestView: View {
    @StateObject private var viewModel: BackendTestViewModel

    init(repository: DemoUsersRepository) {
        _viewModel = StateObject(wrappedValue: BackendTestViewModel(repository: repository))
    }

    var body: some View {
        List {
            Section("Endpoint") {
                Text("\(AppEnvironment.baseURL.absoluteString)/users")
                    .font(.footnote).foregroundStyle(.secondary).textSelection(.enabled)
            }
            if viewModel.isLoading { ProgressView("Loading...") }
            if let message = viewModel.errorMessage { Text(message).foregroundStyle(.red) }
            ForEach(viewModel.users) { user in
                VStack(alignment: .leading, spacing: 4) {
                    Text(user.name).font(.headline)
                    Text(user.email)
                    Text("@\(user.username)").foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("API connectivity test")
        .task { await viewModel.load() }
        .refreshable { await viewModel.load() }
    }
}
