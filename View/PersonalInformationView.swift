import SwiftUI

struct PersonalInformationView: View {
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    @Environment(\.dismiss) var dismiss
    var body: some View {
        let user = viewModel.currentUser
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Navigation Bar
                HStack {
                    Image(systemName: "chevron.left")
                        .font(.title2)
                        .foregroundColor(.black)
                        .onTapGesture { dismiss() }
                    Spacer()
                    Text(languageManager.simplifiedString("personal_details"))
                        .font(.title2)
                    Spacer()
                    Image(systemName: "chevron.left")
                        .opacity(0)
                }
                .padding(.horizontal)
                .padding(.top, 16)
                .padding(.bottom, 8)
                
                Divider()
                
                // Personal Information Section
                Group {
                    Text(languageManager.simplifiedString("personal_information"))
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.horizontal)
                        .padding(.top, 16)
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(languageManager.simplifiedString("name"))
                                .font(.caption)
                                .foregroundColor(.gray)
                            Text(user?.name ?? "-")
                                .font(.body)
                                .fontWeight(.semibold)
                        }
                        Spacer()
                        Image(systemName: "info.circle")
                            .foregroundColor(.gray)
                    }
                    .padding()
                    Divider()
                }
                // Contact Information Section
                Group {
                    Text(languageManager.simplifiedString("contact_information"))
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.horizontal)
                        .padding(.top, 16)
                    VStack(spacing: 0) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(languageManager.simplifiedString("email"))
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text(user?.email ?? "-")
                                    .font(.body)
                                    .fontWeight(.semibold)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        Divider()
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(languageManager.simplifiedString("mobile"))
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text(user?.number ?? "-")
                                    .font(.body)
                                    .fontWeight(.semibold)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        Divider()
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(languageManager.simplifiedString("home_phone"))
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text("-")
                                    .font(.body)
                                    .fontWeight(.semibold)
                            }
                            Spacer()
                        }
                        .padding()
                        Divider()
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(languageManager.simplifiedString("residential_address"))
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text("-")
                                    .font(.body)
                                    .fontWeight(.semibold)
                            }
                            Spacer()
                            Image(systemName: "info.circle")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        Divider()
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(languageManager.simplifiedString("mailing_address"))
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text(languageManager.simplifiedString("same_as_residential"))
                                    .italic()
                                    .font(.body)
                            }
                            Spacer()
                        }
                        .padding()
                    }
                }
                // Footer
                VStack(alignment: .leading, spacing: 8) {
                    Text(languageManager.simplifiedString("star_properties_practise"))
                        .font(.footnote)
                        .foregroundColor(.gray)
                        .padding(.top, 16)
                    Text(languageManager.simplifiedString("player_activity_statements"))
                        .font(.footnote)
                        .fontWeight(.semibold)
                    Text(languageManager.simplifiedString("are_available_on_request"))
                        .font(.footnote)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                .padding(.bottom, 32)
            }
        }
        .background(Color(.systemBackground))
        .navigationBarHidden(true)
    }
} 