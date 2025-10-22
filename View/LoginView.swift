//
//  LoginView.swift
//  mjtest
//
//  Created by apple on 27/4/2025.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    @Environment(\.dismiss) var dismiss
    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var rememberUsername = false
    @State private var isLoading = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Top Bar
                HStack {
                    Spacer()
                    Text(languageManager.simplifiedString("log_in"))
                        .font(.title2)
                        .fontWeight(.medium)
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.title2)
                            .foregroundColor(.black)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 32)
                
                ScrollView {
                    VStack(spacing: 32) {
                        // Brand Logo
                        VStack(spacing: 16) {
                            HStack(spacing: 8) {
                                Text("Mah Jong")
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundColor(.black)
                    
                            }
                            
                            Text(languageManager.simplifiedString("please_log_into_account"))
                                .font(.body)
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 20)
                        }
                        
                        // Login Form
                        VStack(spacing: 24) {
                            // Username Section
                            VStack(alignment: .leading, spacing: 8) {
                                Text(languageManager.simplifiedString("username"))
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.black)
                                
                                TextField(languageManager.simplifiedString("enter_member_id_or_email"), text: $email)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 12)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(8)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(Color(.systemGray4), lineWidth: 1)
                                    )
                                
                                HStack(spacing: 8) {
                                    Button(action: { rememberUsername.toggle() }) {
                                        Image(systemName: rememberUsername ? "checkmark.square.fill" : "square")
                                            .foregroundColor(rememberUsername ? .blue : .gray)
                                    }
                                    Text(languageManager.simplifiedString("remember_username"))
                                        .font(.caption)
                                        .foregroundColor(.black)
                                }
                            }
                            
                            // Password Section
                            VStack(alignment: .leading, spacing: 8) {
                                Text(languageManager.simplifiedString("password"))
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.black)
                                
                                HStack {
                                    if showPassword {
                                        TextField(languageManager.simplifiedString("enter_password"), text: $password)
                                    } else {
                                        SecureField(languageManager.simplifiedString("enter_password"), text: $password)
                                    }
                                    
                                    Button(action: { showPassword.toggle() }) {
                                        Image(systemName: showPassword ? "eye.slash" : "eye")
                                            .foregroundColor(.gray)
                                    }
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(Color(.systemGray6))
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color(.systemGray4), lineWidth: 1)
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        
                        // Login Button
                        Button(action: signIn) {
                            if isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    .scaleEffect(1.2)
                            } else {
                                Text(languageManager.simplifiedString("log_in_button"))
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.purple)
                        .cornerRadius(12)
                        .padding(.horizontal, 20)
                        .disabled(isLoading)
                        
                        // Forgot Password
                        Button(action: {}) {
                            Text(languageManager.simplifiedString("forgot_password"))
                                .font(.body)
                                .foregroundColor(.blue)
                        }
                        
                        // Join Now Section
                        VStack(spacing: 8) {
                            Text(languageManager.simplifiedString("if_you_do_not_have_account"))
                                .font(.body)
                                .foregroundColor(.black) +
                            Text(languageManager.simplifiedString("join_now"))
                                .font(.body)
                                .fontWeight(.semibold)
                                .foregroundColor(.blue)
                        }
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)
                        
                    }
                }
            }
            .background(Color.white)
        }
        .navigationBarHidden(true)
    }
    
    private func signIn() {
        isLoading = true
        
        Task {
            do {
                try await viewModel.signIn(withEmail: email, password: password)
                dismiss()
            } catch {
                print("Sign in error: \(error.localizedDescription)")
            }
            isLoading = false
        }
    }
}

#Preview {
    LoginView()
        .environmentObject(AuthViewModel())
        .environmentObject(LanguageManager())
}

