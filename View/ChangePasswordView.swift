import SwiftUI

struct ChangePasswordView: View {
    @State private var currentPassword: String = ""
    @State private var newPassword: String = ""
    @State private var confirmPassword: String = ""
    @State private var errorMessage: String?
    @State private var successMessage: String?
    @State private var isLoading = false
    @FocusState private var focusedField: Field?
    @EnvironmentObject var viewModel: AuthViewModel // To get user email
    @Environment(\.dismiss) private var dismiss
    
    enum Field: Hashable {
        case current, new, confirm
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.title2)
                            .foregroundColor(.black)
                    }
                    Spacer()
                    Text("Change Password")
                        .font(.title3)
                        .foregroundColor(.black)
                    Spacer()
                    // Invisible for alignment
                    Image(systemName: "chevron.left")
                        .opacity(0)
                }
                .padding(.horizontal)
                .padding(.top, 16)
                .padding(.bottom, 8)
                Divider()
                Form {
                    Section(header: Text("Current Password")) {
                        SecureField("Current Password", text: $currentPassword)
                            .focused($focusedField, equals: .current)
                    }
                    Section(header: Text("New Password")) {
                        SecureField("New Password", text: $newPassword)
                            .focused($focusedField, equals: .new)
                        SecureField("Confirm New Password", text: $confirmPassword)
                            .focused($focusedField, equals: .confirm)
                    }
                    if let error = errorMessage {
                        Section {
                            Text(error)
                                .foregroundColor(.red)
                        }
                    }
                    if let success = successMessage {
                        Section {
                            Text(success)
                                .foregroundColor(.green)
                        }
                    }
                    Section {
                        Button(action: changePassword) {
                            if isLoading {
                                ProgressView()
                            } else {
                                Text("Change Password")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 50)
                                    .background(isFormValid && !isLoading ? Color.blue : Color.gray)
                                    .cornerRadius(12)
                                    .padding(.vertical, 4)
                            }
                        }
                        .disabled(!isFormValid || isLoading)
                        .listRowInsets(EdgeInsets())
                        .buttonStyle(PlainButtonStyle())
                    }
                }
            }
        }
    }
    
    private var isFormValid: Bool {
        !currentPassword.isEmpty && !newPassword.isEmpty && newPassword == confirmPassword && newPassword.count >= 6
    }
    
    private func changePassword() {
        errorMessage = nil
        successMessage = nil
        guard isFormValid else {
            errorMessage = "Please fill all fields correctly."
            return
        }
        
        // Mock password change - in a real app, this would call your backend
        isLoading = true
        
        // Simulate network delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            isLoading = false
            
            // For demo purposes, we'll just show success
            // In a real app, you would validate the current password and update it
            successMessage = "Password changed successfully."
            currentPassword = ""
            newPassword = ""
            confirmPassword = ""
        }
    }
}

struct ChangePasswordView_Previews: PreviewProvider {
    static var previews: some View {
        ChangePasswordView().environmentObject(AuthViewModel())
    }
} 
