import SwiftUI

struct OTPView: View {
    @StateObject private var viewModel: OTPViewModel

    init(mobile: String, authService: AuthServicing, authStore: AuthStore) {
        _viewModel = StateObject(wrappedValue: OTPViewModel(
            mobile: mobile,
            authService: authService,
            authStore: authStore
        ))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Verify OTP").font(.title.bold())
            Text("Enter the 6-digit code sent to +91 \(viewModel.mobile)")
                .foregroundStyle(.secondary)
            TextField("------", text: $viewModel.otp)
                .keyboardType(.numberPad).textContentType(.oneTimeCode)
                .multilineTextAlignment(.center).font(.title2).textFieldStyle(.roundedBorder)
                .onChange(of: viewModel.otp) { _, value in
                    viewModel.otp = String(value.filter(\.isNumber).prefix(6))
                }
            if let message = viewModel.errorMessage { Text(message).foregroundStyle(.red) }
            Button {
                Task { await viewModel.verify() }
            } label: {
                Text(viewModel.isLoading ? "Verifying..." : "Verify")
                    .frame(maxWidth: .infinity).padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .disabled(!viewModel.canVerify)

            Button(viewModel.secondsRemaining > 0
                   ? "Resend OTP in \(viewModel.secondsRemaining)s" : "Resend OTP") {
                Task { await viewModel.resend() }
            }
            .disabled(viewModel.secondsRemaining > 0)
            .frame(maxWidth: .infinity)
            Spacer()
        }
        .padding(24)
    }
}
