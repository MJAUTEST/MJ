import SwiftUI

struct RegistrationView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var name: String = ""
    @State private var bod: Date = Date()
    @State private var memberNumber: String = ""
    @State private var errorMessage: String?
    @State private var showAlert = false
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    @Environment(\.dismiss) var dismiss
    
    private var passwordsMatch: Bool {
        !password.isEmpty && !confirmPassword.isEmpty && password == confirmPassword
    }
    
    private var isFormValid: Bool {
        !name.isEmpty && !email.isEmpty && !password.isEmpty && passwordsMatch && !memberNumber.isEmpty
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header
                VStack(spacing: 8) {
                    Image(systemName: "person.crop.circle.badge.plus")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    Text(languageManager.simplifiedString("create_account"))
                        .font(.title)
                        .fontWeight(.bold)
                }
                .padding(.top, 30)
                
                // Form
                VStack(spacing: 15) {
                    // Personal Information
                    VStack(alignment: .leading, spacing: 8) {
                        Text(languageManager.simplifiedString("personal_information"))
                            .font(.headline)
                            .foregroundColor(.gray)
                        
                        CustomTextField(text: $name, placeholder: languageManager.simplifiedString("full_name"), systemImage: "person")
                            .autocapitalization(.words)
                        
                        CustomTextField(text: $memberNumber, placeholder: languageManager.simplifiedString("member_number"), systemImage: "number")
                        
                        DatePicker(languageManager.simplifiedString("birth_of_date"), selection: $bod, displayedComponents: .date)
                            .datePickerStyle(.compact)
                            .padding(.horizontal)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Credentials
                    VStack(alignment: .leading, spacing: 8) {
                        Text(languageManager.simplifiedString("credentials"))
                            .font(.headline)
                            .foregroundColor(.gray)
                        
                        CustomTextField(text: $email, placeholder: languageManager.simplifiedString("email"), systemImage: "envelope")
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                        
                        CustomSecureField(text: $password, placeholder: languageManager.simplifiedString("password"), systemImage: "lock")
                        
                        CustomSecureField(text: $confirmPassword, placeholder: languageManager.simplifiedString("confirm_password"), systemImage: "lock.fill")
                        
                        if !password.isEmpty && !confirmPassword.isEmpty && !passwordsMatch {
                            HStack {
                                Image(systemName: "exclamationmark.circle.fill")
                                Text(languageManager.simplifiedString("passwords_do_not_match"))
                            }
                            .foregroundColor(.red)
                            .font(.caption)
                            .padding(.horizontal)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                .padding(.horizontal)
                
                // Register Button
                Button {
                    if !passwordsMatch {
                        errorMessage = languageManager.simplifiedString("passwords_do_not_match")
                        showAlert = true
                        return
                    }
                    
                    Task {
                        do {
                            try await viewModel.createUser(withEmail: email, password: password, name: name, bod: bod, memberNumber: memberNumber)
                            dismiss()
                        } catch {
                            errorMessage = error.localizedDescription
                            showAlert = true
                        }
                    }
                } label: {
                    Text(languageManager.simplifiedString("register"))
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(isFormValid ? Color.blue : Color.gray)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }
                .disabled(!isFormValid)
                
                Spacer()
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .alert(languageManager.simplifiedString("error_title"), isPresented: $showAlert) {
            Button(languageManager.simplifiedString("ok"), role: .cancel) { }
        } message: {
            Text(errorMessage ?? languageManager.simplifiedString("unknown_error"))
        }
    }
}

// Custom TextField
struct CustomTextField: View {
    @Binding var text: String
    let placeholder: String
    let systemImage: String
    
    var body: some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundColor(.gray)
            TextField(placeholder, text: $text)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(8)
    }
}

// Custom SecureField
struct CustomSecureField: View {
    @Binding var text: String
    let placeholder: String
    let systemImage: String
    
    var body: some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundColor(.gray)
            SecureField(placeholder, text: $text)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(8)
    }
}

#Preview {
    NavigationView {
        RegistrationView()
            .environmentObject(AuthViewModel())
            .environmentObject(LanguageManager())
    }
}


