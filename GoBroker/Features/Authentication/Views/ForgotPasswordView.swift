import SwiftUI

struct ForgotPasswordView: View {
    @StateObject private var viewModel: ForgotPasswordViewModel

    init(authService: AuthServicing) {
        _viewModel = StateObject(wrappedValue: ForgotPasswordViewModel(authService: authService))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Forgot Password").font(.title.bold())
            Text("Enter your email and we'll send a reset link if an account exists.")
                .foregroundStyle(.secondary)
            TextField("Email", text: $viewModel.email)
                .keyboardType(.emailAddress).textInputAutocapitalization(.never)
                .autocorrectionDisabled().textFieldStyle(.roundedBorder)
            if let message = viewModel.errorMessage { Text(message).foregroundStyle(.red) }
            Button {
                Task { await viewModel.submit() }
            } label: {
                Text(viewModel.isLoading ? "Sending..." : "Send reset link")
                    .frame(maxWidth: .infinity).padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.isLoading || viewModel.email.isEmpty)
            Spacer()
        }
        .padding(24)
        .navigationBarTitleDisplayMode(.inline)
        .alert("Check your email", isPresented: $viewModel.didRequestReset) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("If an account exists for \(viewModel.email), a reset link will be sent. (Demo only)")
        }
    }
}
