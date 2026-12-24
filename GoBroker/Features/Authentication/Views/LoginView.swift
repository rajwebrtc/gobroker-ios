import SwiftUI

struct LoginView: View {
    @EnvironmentObject private var container: AppContainer
    @EnvironmentObject private var authStore: AuthStore
    @StateObject private var viewModel: LoginViewModel

    init(authService: AuthServicing, authStore: AuthStore) {
        _viewModel = StateObject(wrappedValue: LoginViewModel(
            authService: authService,
            authStore: authStore
        ))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("GoBroker").font(.largeTitle.bold()).foregroundStyle(.blue)
                Text("Find. Connect. Move.").foregroundStyle(.secondary)
                Text("Welcome Back!")
                    .font(.title2.bold())
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 24)

                Picker("Method", selection: $viewModel.method) {
                    Text("Mobile (OTP)").tag(LoginViewModel.LoginMethod.mobileOTP)
                    Text("Email & Password").tag(LoginViewModel.LoginMethod.emailPassword)
                }
                .pickerStyle(.segmented)

                if viewModel.method == .mobileOTP {
                    TextField("Enter mobile number", text: $viewModel.mobile)
                        .keyboardType(.numberPad)
                        .textFieldStyle(.roundedBorder)
                } else {
                    TextField("Email", text: $viewModel.email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                    SecureField("Password", text: $viewModel.password)
                        .textFieldStyle(.roundedBorder)
                }

                if let message = viewModel.errorMessage {
                    Text(message).foregroundStyle(.red).frame(maxWidth: .infinity, alignment: .leading)
                }

                Button {
                    Task { await viewModel.submit() }
                } label: {
                    Text(viewModel.isLoading ? "Please wait..." :
                         (viewModel.method == .mobileOTP ? "Send OTP" : "Sign In"))
                        .frame(maxWidth: .infinity).padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isLoading)

                if viewModel.method == .emailPassword {
                    NavigationLink("Forgot Password?") {
                        ForgotPasswordView(authService: container.authService)
                    }
                }

                HStack {
                    Text("Don't have an account?").foregroundStyle(.secondary)
                    NavigationLink("Sign Up") {
                        SignUpView(authService: container.authService, authStore: authStore)
                    }.fontWeight(.semibold)
                }
                .padding(.top, 8)

                NavigationLink("Test backend (dev only)") {
                    BackendTestView(repository: container.demoUsersRepository)
                }
                .font(.footnote)
            }
            .padding(24)
        }
        .navigationDestination(isPresented: $viewModel.shouldShowOTP) {
            OTPView(mobile: viewModel.mobile, authService: container.authService, authStore: authStore)
        }
        .onChange(of: viewModel.method) { _, _ in viewModel.errorMessage = nil }
    }
}
