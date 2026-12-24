import SwiftUI

struct SignUpView: View {
    @StateObject private var viewModel: SignUpViewModel

    init(authService: AuthServicing, authStore: AuthStore) {
        _viewModel = StateObject(wrappedValue: SignUpViewModel(
            authService: authService,
            authStore: authStore
        ))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Create account").font(.title.bold())
                TextField("Full name", text: $viewModel.name)
                    .textContentType(.name).textFieldStyle(.roundedBorder)
                TextField("Email", text: $viewModel.email)
                    .keyboardType(.emailAddress).textInputAutocapitalization(.never)
                    .autocorrectionDisabled().textFieldStyle(.roundedBorder)
                SecureField("Password (min 8 characters)", text: $viewModel.password)
                    .textFieldStyle(.roundedBorder)
                Text("I am a").font(.headline).padding(.top, 8)

                ForEach(Role.allCases) { role in
                    Button { viewModel.role = role } label: {
                        HStack {
                            Text(role.rawValue).foregroundStyle(.primary)
                            Spacer()
                            if viewModel.role == role {
                                Image(systemName: "checkmark.circle.fill").foregroundStyle(.blue)
                            }
                        }
                        .padding()
                        .overlay(RoundedRectangle(cornerRadius: 12)
                            .stroke(viewModel.role == role ? Color.blue : Color.gray.opacity(0.3), lineWidth: 2))
                    }
                }

                if let message = viewModel.errorMessage { Text(message).foregroundStyle(.red) }

                Button {
                    Task { await viewModel.submit() }
                } label: {
                    Text(viewModel.isLoading ? "Creating..." : "Sign Up")
                        .frame(maxWidth: .infinity).padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isLoading)
            }
            .padding(24)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
