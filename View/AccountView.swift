import SwiftUI
import UserNotifications

struct AccountView: View {
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    @State private var selectedDestination = "Sydney"
    @State private var showDestinationSheet = false
    @State private var navigateToLogin = false
    @State private var navigateToRegistration = false // Add this state
    @State private var showNotifications = false
    @State private var showBlacklist = false
    @State private var showFamilyMember = false
    @State private var showChangePassword = false
    @State private var marketingCommunicationsEnabled = false // Add this state
    @State private var showLanguageSettings = false

    var isLoggedIn: Bool { viewModel.currentUser != nil }

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Title
                VStack(spacing: 0) {
                    Spacer().frame(height: 15)
                    Text(languageManager.simplifiedString("account_title"))
                        .font(.title2)
                        .padding(.top, 8)
                    Divider().padding(.top, 8)
                }
                .background(Color.white)

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 0) {
                        if !isLoggedIn {
                            NotLoggedInBanner(navigateToLogin: $navigateToLogin, navigateToRegistration: $navigateToRegistration)
                            AboutSection()
                        }
                        if isLoggedIn, let user = viewModel.currentUser {
                            MyAccountSection(user: user, showNotifications: $showNotifications, showBlacklist: $showBlacklist, showFamilyMember: $showFamilyMember)
                        }
                        PreferencesSection(
                            selectedDestination: $selectedDestination, 
                            showDestinationSheet: $showDestinationSheet,
                            marketingCommunicationsEnabled: $marketingCommunicationsEnabled,
                            showLanguageSettings: $showLanguageSettings
                        )
                        .environmentObject(viewModel)
                        if isLoggedIn {
                            SecuritySection(showChangePassword: $showChangePassword)
                        }
                        HelpSection()
                        if isLoggedIn {
                            LogoutSection {
                                viewModel.signOut()
                            }
                        }
                    }
                    .background(Color.white)
                }
            }
            .background(Color.white)
            .navigationBarHidden(true)
            .sheet(isPresented: $showNotifications) {
                NotificationView()
            }
            .sheet(isPresented: $showBlacklist) {
                BlackListView()
            }
            .sheet(isPresented: $showFamilyMember) {
                FamilyMemberView()
            }
            .sheet(isPresented: $showChangePassword) {
                ChangePasswordView()
            }
            .sheet(isPresented: $showLanguageSettings) {
                LanguageSettingsView()
            }
            .navigationDestination(isPresented: $navigateToLogin) {
                LoginView().environmentObject(viewModel)
            }
            .navigationDestination(isPresented: $navigateToRegistration) {
                RegistrationView().environmentObject(viewModel)
            }
            .onAppear {
                // Language is now automatically loaded by the shared LanguageManager
            }
        }
    }
}

// MARK: - Subviews

struct NotLoggedInBanner: View {
    @Binding var navigateToLogin: Bool
    @Binding var navigateToRegistration: Bool
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        VStack {
            ZStack {
                RoundedRectangle(cornerRadius: 0)
                    .fill(LinearGradient(
                        gradient: Gradient(colors: [Color.green, Color.green.opacity(0.8)]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(height: 180)
                Text(languageManager.simplifiedString("get_card_to_play_mahjong"))
                    .font(.title2).bold()
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
            }
            .padding(.bottom, 24)
            Button(action: { navigateToRegistration = true }) {
                Text(languageManager.simplifiedString("join_now"))
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.green)
                    .cornerRadius(12)
                    .padding(.horizontal, 32)
            }
            .padding(.top, 8)
            HStack(spacing: 4) {
                Text(languageManager.simplifiedString("already_member"))
                    .foregroundColor(.gray)
                Button(action: { navigateToLogin = true }) {
                    Text(languageManager.simplifiedString("log_in_button"))
                        .fontWeight(.bold)
                        .foregroundColor(Color.green)
                        .underline()
                }
            }
            .font(.subheadline)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .background(Color.white)
    }
}

struct AboutSection: View {
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        VStack(spacing: 0) {
            AccountLinkRow(title: languageManager.simplifiedString("about_star_club"))
            Divider()
            AccountLinkRow(title: languageManager.simplifiedString("about_player_card"))
        }
        .background(Color.white)
    }
}

struct MyAccountSection: View {
    let user: User
    @Binding var showNotifications: Bool
    @Binding var showBlacklist: Bool
    @Binding var showFamilyMember: Bool
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        AccountSectionHeader(text: languageManager.simplifiedString("my_account"))
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 2) {
                Text(languageManager.simplifiedString("name"))
                    .font(.caption)
                    .foregroundColor(.gray)
                    .padding(.top, 12)
                Text(user.name)
                    .font(.body)
                    .foregroundColor(.black)
                    .padding(.bottom, 4)
                Divider()
                Text(languageManager.simplifiedString("account_number"))
                    .font(.caption)
                    .foregroundColor(.gray)
                Text(user.number)
                    .font(.body)
                    .foregroundColor(.black)
                    .padding(.bottom, 12)
            }
            .padding(.horizontal, 16)
            .background(Color.white)
            Divider()
            NavigationLink(destination: PersonalInformationView()) {
                AccountChevronRow(title: languageManager.simplifiedString("personal_details"))
            }
            Divider()
            Button(action: { showNotifications = true }) {
                AccountChevronRow(title: languageManager.simplifiedString("my_notifications"))
            }
            Divider()
            Button(action: { showFamilyMember = true }) {
                AccountChevronRow(title: languageManager.simplifiedString("family_member"))
            }
            Divider()
            Button(action: { showBlacklist = true }) {
                AccountChevronRow(title: languageManager.simplifiedString("blacklist"))
            }
        }
        .background(Color.white)
    }
}

struct PreferencesSection: View {
    @Binding var selectedDestination: String
    @Binding var showDestinationSheet: Bool
    @Binding var marketingCommunicationsEnabled: Bool
    @Binding var showLanguageSettings: Bool
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    
    var isLoggedIn: Bool { viewModel.currentUser != nil }
    
    var body: some View {
        AccountSectionHeader(text: languageManager.simplifiedString("preferences"))
        VStack(spacing: 0) {
            Button(action: { showDestinationSheet = true }) {
                AccountChevronRow(title: languageManager.simplifiedString("select_destination"), detail: selectedDestination)
            }
            .actionSheet(isPresented: $showDestinationSheet) {
                ActionSheet(
                    title: Text(languageManager.simplifiedString("select_destination")),
                    buttons: [
                        .default(Text("Sydney")) { selectedDestination = "Sydney" },
                        .default(Text("Melbourne")) { selectedDestination = "Melbourne" },
                        .default(Text("Gold Coast")) { selectedDestination = "Gold Coast" },
                        .cancel()
                    ]
                )
            }
            Divider()
            Button(action: { showLanguageSettings = true }) {
                AccountChevronRow(title: languageManager.simplifiedString("language"), detail: languageManager.currentLanguage.displayName)
            }
            if isLoggedIn {
                Divider()
                MarketingCommunicationsRow(isEnabled: $marketingCommunicationsEnabled)
            }
        }
        .background(Color.white)
    }
}

// MARK: - Marketing Communications Row
struct MarketingCommunicationsRow: View {
    @Binding var isEnabled: Bool
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(languageManager.simplifiedString("marketing_communications"))
                    .font(.body)
                    .foregroundColor(.black)
            }
            Spacer()
            Toggle("", isOn: $isEnabled)
                .toggleStyle(SwitchToggleStyle(tint: .green))
                .onChange(of: isEnabled) { oldValue, newValue in
                    handleMarketingToggleChange(enabled: newValue)
                }
        }
        .padding(.horizontal, 16)
        .frame(height: 60)
        .background(Color.white)
    }
    
    private func handleMarketingToggleChange(enabled: Bool) {
        // Handle the toggle change
        if enabled {
            // Enable push notifications
            requestNotificationPermission()
        } else {
            // Disable push notifications
            disableNotifications()
        }
    }
    
    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            DispatchQueue.main.async {
                if granted {
                    print("Notification permission granted")
                    // You can also register for remote notifications here
                    UIApplication.shared.registerForRemoteNotifications()
                } else {
                    print("Notification permission denied")
                    // Revert the toggle if permission is denied
                    isEnabled = false
                }
            }
        }
    }
    
    private func disableNotifications() {
        // Disable notifications
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        UNUserNotificationCenter.current().removeAllDeliveredNotifications()
        print("Notifications disabled")
    }
}

struct SecuritySection: View {
    @Binding var showChangePassword: Bool
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        AccountSectionHeader(text: languageManager.simplifiedString("security"))
        VStack(spacing: 0) {
            Button(action: { showChangePassword = true }) {
                AccountChevronRow(title: languageManager.simplifiedString("change_password"))
            }
            Divider()
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("enable_biometric_login"))
            }
        }
        .background(Color.white)
    }
}

struct HelpSection: View {
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        AccountSectionHeader(text: languageManager.simplifiedString("help"))
        VStack(spacing: 0) {
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("our_socials"))
            }
            Divider()
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("guest_feedback"))
            }
            Divider()
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("contact_us"))
            }
            Divider()
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("code_of_conduct"))
            }
            Divider()
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("mahjong_rules"))
            }
            Divider()
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("privacy_policy"))
            }
            Divider()
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("terms_and_conditions"))
            }
            Divider()
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("terms_of_use"))
            }
            Divider()
            Button(action: {}) {
                AccountChevronRow(title: languageManager.simplifiedString("faq"))
            }
        }
        .background(Color.white)
    }
}

struct LogoutSection: View {
    @EnvironmentObject var languageManager: LanguageManager
    let action: () -> Void
    
    var body: some View {
        AccountSectionHeader(text: "")
        VStack(spacing: 0) {
            Button(action: action) {
                Text(languageManager.simplifiedString("log_out"))
                    .font(.headline)
                    .foregroundColor(.red)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.white)
                    .cornerRadius(12)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
            }
            .padding(.bottom, 50)
        }
        .background(Color.white)
    }
}

struct AccountSectionHeader: View {
    let text: String
    var body: some View {
        HStack {
            Text(text)
                .font(.caption2)
                .foregroundColor(.gray)
                .textCase(.uppercase)
                .padding(.leading, 16)
                .padding(.vertical, 12)
            Spacer()
        }
        .background(Color(.systemGray5))
    }
}

struct AccountChevronRow: View {
    let title: String
    var detail: String? = nil
    var body: some View {
        HStack {
            Text(title)
                .font(.body)
                .foregroundColor(.black)
            Spacer()
            if let detail = detail {
                Text(detail)
                    .font(.body)
                    .foregroundColor(.gray)
            }
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.system(size: 16, weight: .semibold))
        }
        .padding(.horizontal, 16)
        .frame(height: 48)
        .background(Color.white)
    }
}

struct AccountLinkRow: View {
    let title: String
    var body: some View {
        HStack {
            Text(title)
                .font(.body)
                .foregroundColor(.black)
            Spacer()
            Image(systemName: "arrow.up.right")
                .foregroundColor(.gray)
                .font(.system(size: 16, weight: .semibold))
        }
        .padding(.horizontal, 16)
        .frame(height: 48)
        .background(Color.white)
    }
}

#Preview {
    AccountView()
        .environmentObject(AuthViewModel())
        .environmentObject(LanguageManager())
}
