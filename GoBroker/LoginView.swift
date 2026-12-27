import SwiftUI

struct LoginView: View {
    @EnvironmentObject var auth: AuthStore

    @State private var tab = 0
    @State private var mobile = ""
    @State private var email = ""
    @State private var password = ""
    @State private var errorText = ""
    @State private var loading = false
    @State private var showOtp = false
    @State private var googleMessage = ""
    @State private var showGoogleMessage = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("GoBroker")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Color(red: 0.082, green: 0.369, blue: 0.937))
                Text("Find. Connect. Move.")
                    .foregroundStyle(.secondary)

                Text("Welcome Back!")
                    .font(.title2.bold())
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 24)

                Picker("Method", selection: $tab) {
                    Text("Mobile (OTP)").tag(0)
                    Text("Email & Password").tag(1)
                }
                .pickerStyle(.segmented)

                if tab == 0 {
                    TextField("Enter mobile number", text: $mobile)
                        .keyboardType(.numberPad)
                        .textFieldStyle(.roundedBorder)
                } else {
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                    SecureField("Password", text: $password)
                        .textFieldStyle(.roundedBorder)
                }

                if !errorText.isEmpty {
                    Text(errorText)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                Button(action: submit) {
                    Text(loading ? "Please wait..." : (tab == 0 ? "Send OTP" : "Sign In"))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .disabled(loading)

                if tab == 1 {
                    NavigationLink("Forgot Password?") {
                        ForgotPasswordView()
                    }
                }

                HStack {
                    Rectangle().frame(height: 1).foregroundStyle(.gray.opacity(0.3))
                    Text("OR").font(.footnote).foregroundStyle(.secondary)
                    Rectangle().frame(height: 1).foregroundStyle(.gray.opacity(0.3))
                }

                Button(action: googleSignIn) {
                    HStack(spacing: 10) {
                        Image("google_logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                        Text("Continue with Google")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                }
                .buttonStyle(.bordered)
                .disabled(loading)

                HStack {
                    Text("Don't have an account?")
                        .foregroundStyle(.secondary)
                    NavigationLink("Sign Up") {
                        SignUpView()
                    }
                    .fontWeight(.semibold)
                }
                .padding(.top, 8)

                NavigationLink("Test backend (dev only)") {
                    BackendTestView()
                }
                .font(.footnote)
            }
            .padding(24)
        }
        .navigationDestination(isPresented: $showOtp) {
            OtpView(mobile: mobile)
        }
        .onChange(of: tab) {
            errorText = ""
        }
        .alert("Google sign-in", isPresented: $showGoogleMessage) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(googleMessage)
        }
    }

    func submit() {
        errorText = ""
        loading = true
        Task {
            do {
                if tab == 0 {
                    try await AuthService.sendOtp(mobile: mobile)
                    showOtp = true
                } else {
                    let token = try await AuthService.login(email: email, password: password)
                    auth.signIn(token: token)
                }
            } catch {
                errorText = error.localizedDescription
            }
            loading = false
        }
    }

    func googleSignIn() {
        let clientID = Bundle.main.object(forInfoDictionaryKey: "GIDClientID") as? String ?? ""
        if clientID.isEmpty {
            googleMessage = "Google Client ID is not set yet."
            showGoogleMessage = true
            return
        }

        loading = true
        Task {
            do {
                if let _ = try await GoogleAuthService.signIn() {
                    googleMessage = "Google sign-in worked. The next step is sending the token to the backend, which is not available yet."
                    showGoogleMessage = true
                }
            } catch {
                googleMessage = error.localizedDescription
                showGoogleMessage = true
            }
            loading = false
        }
    }
}
