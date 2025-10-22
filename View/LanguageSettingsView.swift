//
//  LanguageSettingsView.swift
//  mjtest
//
//  Created by apple on 27/4/2025.
//

import SwiftUI

struct LanguageSettingsView: View {
    @EnvironmentObject var languageManager: LanguageManager
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            List {
                Section(header: Text(languageManager.simplifiedString("select_language"))) {
                    ForEach(LanguageManager.Language.allCases, id: \.self) { language in
                        Button(action: {
                            // Immediately update the language
                            languageManager.changeLanguage(to: language)
                        }) {
                            HStack {
                                Text(language.flag)
                                    .font(.title2)
                                
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(language.displayName)
                                        .font(.body)
                                        .foregroundColor(.primary)
                                    
                                    Text(language.rawValue.uppercased())
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                if languageManager.currentLanguage == language {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.blue)
                                        .font(.body)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                

            }
            .navigationTitle(languageManager.simplifiedString("language"))
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(languageManager.simplifiedString("done")) {
                        dismiss()
                    }
                }
            }
        }
        .onAppear {
            // Language is now automatically loaded by the shared LanguageManager
        }
    }
}

#Preview {
    AccountView()
        .environmentObject(AuthViewModel())
        .environmentObject(LanguageManager())
}
