import SwiftUI

struct SignUpView: View {
    @Environment(\.dismiss) var dismiss

    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var mobile = ""
    @State private var errorText = ""
    @State private var loading = false
    @State private var showDone = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Create account")
                    .font(.title.bold())

                TextField("First name", text: $firstName)
                    .textContentType(.givenName)
                    .textFieldStyle(.roundedBorder)

                TextField("Last name", text: $lastName)
                    .textContentType(.familyName)
                    .textFieldStyle(.roundedBorder)

                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)

                TextField("Mobile number", text: $mobile)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)

                if !errorText.isEmpty {
                    Text(errorText)
                        .foregroundStyle(.red)
                }

                Button(action: submit) {
                    Text(loading ? "Creating..." : "Sign Up")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .disabled(loading)
            }
            .padding(24)
        }
        .navigationBarTitleDisplayMode(.inline)
        .alert("Account created", isPresented: $showDone) {
            Button("OK") { dismiss() }
        } message: {
            Text("Your account is saved. Please log in.")
        }
    }

    func submit() {
        errorText = ""

        let first = firstName.trimmingCharacters(in: .whitespaces)
        let last = lastName.trimmingCharacters(in: .whitespaces)
        let mail = email.trimmingCharacters(in: .whitespaces)

        if first.isEmpty || last.isEmpty {
            errorText = "Enter your first and last name"
            return
        }
        if mail.range(of: "^\\S+@\\S+\\.\\S+$", options: .regularExpression) == nil {
            errorText = "Enter a valid email"
            return
        }
        if mobile.range(of: "^[6-9][0-9]{9}$", options: .regularExpression) == nil {
            errorText = "Enter a valid 10-digit mobile number"
            return
        }

        loading = true
        let body = CreateUserRequest(firstName: first, lastName: last, email: mail, mobile: mobile)
        Task {
            do {
                _ = try await UserService.createUser(body)
                showDone = true
            } catch {
                errorText = error.localizedDescription
            }
            loading = false
        }
    }
}
