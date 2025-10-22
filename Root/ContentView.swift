//
//  ContentView.swift
//  test
//
//  Created by apple on 24/4/2025.
//

import SwiftUI
import Foundation

struct ContentView: View {
    @State private var selectedTab: Int = 0
    @State private var navigateToBarCodeView = false
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    @State private var showCenterPopup = false
    @State private var navigateToPlayView = false // Add this for Live Score navigation
    @State private var navigateToPersonalInfo = false // Add this for Personal Info navigation
    @State private var navigateToMyProfile = false // Add this for My Profile navigation
    
    // Games played is now managed by AuthViewModel
    // Not logged in: Black logo
    // < 50: Silver logo, 50-149: Gold logo, >= 150: Blue logo
    
    // Computed property for header image based on rank
    private var headerImageName: String {
        if viewModel.totalGamesPlayed < 50 {
            return "silver ma logo"
        } else if viewModel.totalGamesPlayed < 150 {
            return "gold ma logo"
        } else {
            return "Blue ma logo" // Using the actual image name from Assets
        }
    }
    
    // Helper computed properties for games calculation
    private var gamesToNextRank: Int {
        if viewModel.totalGamesPlayed < 50 {
            return 50 - viewModel.totalGamesPlayed
        } else if viewModel.totalGamesPlayed < 150 {
            return 150 - viewModel.totalGamesPlayed
        } else {
            return 0
        }
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                if selectedTab == 3 {
                    AccountView()
                        .environmentObject(viewModel)
                }
                else if selectedTab == 2 {
                    EventView()
                        .environmentObject(viewModel)
                }
                else if selectedTab == 1 {
                    OfferView()
                        .environmentObject(viewModel)
                }
                else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 30) {
                            // Header image - different based on login status and rank
                            ZStack(alignment: .trailing) {
                                if let name = viewModel.currentUser?.name {
                                    // Logged in - show rank-based header with greeting and arrow
                                    Image(headerImageName)
                                        .resizable()
                                        .scaledToFill()
                                        .clipped()
                                    
                                    // Centered greeting
                                    Spacer()
                                    Text("\(languageManager.simplifiedString("hi")) \(name)")
                                        .font(.system(size: 23, weight: .regular, design: .default))
                                        .foregroundColor(.white)
                                        .shadow(color: .black.opacity(0.3), radius: 6, x: 0, y: 2)
                                        .frame(maxWidth: .infinity)
                                        .multilineTextAlignment(.center)
                                        .offset(y: 80)
                                    
                                    // Arrow button for logged in users
                                    Button(action: {
                                        navigateToBarCodeView = true
                                    }) {
                                        Image(systemName: "arrow.right.circle.fill")
                                            .resizable()
                                            .frame(width: 32, height: 32)
                                            .foregroundColor(.white)
                                            .opacity(0.5)
                                            .shadow(radius: 4)
                                    }
                                    .padding(.trailing, 16)
                                } else {
                                    // Not logged in - show black header without greeting and arrow
                                    Image("black ma logo") // Use black image for non-logged in users
                                        .resizable()
                                        .scaledToFill()
                                        .clipped()
                                        .frame(height: 100) // Add explicit height to match logged-in version
                                }
                            }
                            .frame(height: 40)
                            .padding(.top, 60) // Add top padding to move banner down
                            .frame(height: 120)
                            
                            // Add vertical spacing after the image
                            .padding(.bottom, 0)
                            
                            // Total Games and Live Score - only show when logged in
                            if let _ = viewModel.currentUser {
                                HStack {
                                    VStack {
                                        Text("\(viewModel.totalGamesPlayed)/\(gamesToNextRank == 0 ? "∞" : String(viewModel.totalGamesPlayed + gamesToNextRank))")
                                            .font(.system(size: 15, weight: .regular, design: .default))
                                            .foregroundColor(.gray)
                                        Text(languageManager.simplifiedString("total_games"))
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                    }
                                    .frame(maxWidth: .infinity)
                                    Divider()
                                        .frame(height: 32)
                                    Button(action: { navigateToPlayView = true }) { // Make Live Score clickable
                                        VStack {
                                            Text(languageManager.simplifiedString("live_score"))
                                                .font(.system(size: 15, weight: .regular, design: .default))
                                                .foregroundColor(.gray)
                                        }
                                        .frame(maxWidth: 200)
                                        .frame(maxHeight: 150)
                                    }
                                }
                                .padding(.horizontal, 0)
                                .offset(y: 105)
                            }
                            
                            
                            // Todays Games
                            Spacer(minLength: 70)
                            SectionHeader(title: languageManager.simplifiedString("todays_games"))
                                .environmentObject(languageManager)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    CardView(image: "today1", title: "Manly")
                                    CardView(image: "today1", title: "Manly")
                                }
                                .padding(.horizontal)
                            }
                            
                            // Championships
                            SectionHeader(title: languageManager.simplifiedString("championships"))
                                .environmentObject(languageManager)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    CardView(image: "Cham1", title: "Hurstville")
                                    CardView(image: "Cham1", title: "Hurstville")
                                }
                                .padding(.horizontal)
                            }
                            // Venue Finals
                            SectionHeader(title: languageManager.simplifiedString("venue_finals"))
                                .environmentObject(languageManager)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    CardView(image: "Venue1", title: "St. George")
                                    CardView(image: "Venue1", title: "St. George")
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding(.bottom, 100) // Space for tab bar
                    }
                }
                
                // Custom Tab Bar
                CustomTabBar(selectedTab: $selectedTab, showCenterPopup: $showCenterPopup, navigateToBarCodeView: $navigateToBarCodeView, navigateToPlayView: $navigateToPlayView, navigateToPersonalInfo: $navigateToPersonalInfo, navigateToMyProfile: $navigateToMyProfile)
                    .environmentObject(languageManager)
            }
            .edgesIgnoringSafeArea(.bottom)
            // Navigation destinations available across all tabs
            .navigationDestination(isPresented: $navigateToBarCodeView) {
                BarCodeView()
            }
            .navigationDestination(isPresented: $navigateToPlayView) {
                PlayView()
            }
            .navigationDestination(isPresented: $navigateToPersonalInfo) {
                PersonalInformationView().environmentObject(viewModel)
            }
            .navigationDestination(isPresented: $navigateToMyProfile) {
                MyProfileView().environmentObject(languageManager)
            }
        }
    }
}

struct SectionHeader: View {
    let title: String
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        HStack {
            Text(title)
                .font(.title2)
            Spacer()
            Text(languageManager.simplifiedString("view_all"))
                .foregroundColor(.gray)
        }
        .padding(.horizontal)
    }
}

struct CardView: View {
    let image: String
    let title: String
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(image)
                .resizable()
                .aspectRatio(1.5, contentMode: .fill)
                .frame(width: 220, height: 140)
                .clipped()
                .cornerRadius(16)
            
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .padding(.bottom, 12)
                .padding(.leading, 12)
        }
        .frame(width: 220, height: 140)
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: Int
    @Binding var showCenterPopup: Bool
    @Binding var navigateToBarCodeView: Bool // Add this binding
    @Binding var navigateToPlayView: Bool // Add this binding
    @Binding var navigateToPersonalInfo: Bool // Add this binding
    @Binding var navigateToMyProfile: Bool // Add this binding
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    @State private var navigateToBarCodeViewSheet = false // Add this state
    
    var body: some View {
        ZStack {
            HStack {
                TabBarButton(icon: "house.fill", label: languageManager.simplifiedString("home"), isSelected: selectedTab == 0) { selectedTab = 0 }
                TabBarButton(icon: "tag.fill", label: languageManager.simplifiedString("offers"), isSelected: selectedTab == 1) { selectedTab = 1 }
                Spacer().frame(width: 60) // Space for center button
                TabBarButton(icon: "rectangle.stack.fill", label: languageManager.simplifiedString("play"), isSelected: selectedTab == 2) { selectedTab = 2 }
                TabBarButton(icon: "person.fill", label: languageManager.simplifiedString("account"), isSelected: selectedTab == 3) { selectedTab = 3 }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Color.white.ignoresSafeArea(edges: .bottom))
            
            // Center Button
            Button(action: {
                showCenterPopup = true
            }) {
                ZStack {
                                    Image("pop") // Replace "img1" with your image name from Assets.xcassets
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 60, height: 60)
                                        .clipShape(Circle())
                                }
            }
            .offset(y: -30)
            .sheet(isPresented: $showCenterPopup) {
                CenterPopupView(showCenterPopup: $showCenterPopup, navigateToBarCodeView: $navigateToBarCodeView, navigateToPlayView: $navigateToPlayView, navigateToPersonalInfo: $navigateToPersonalInfo, navigateToMyProfile: $navigateToMyProfile)
                    .environmentObject(viewModel)
                    .environmentObject(languageManager)
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.visible)
            }
        }
        .frame(height: 80)
    }
}

struct TabBarButton: View {
    let icon: String
    let label: String
    let isSelected: Bool
    let action: () -> Void
    
    private let customGreen = Color(hex: "#1e4823")
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? customGreen : .gray)
                Text(label)
                    .font(.caption)
                    .foregroundColor(isSelected ? customGreen : .gray)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

// Extension to create Color from hex string
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// Add a placeholder for the popup view
struct CenterPopupView: View {
    @Binding var showCenterPopup: Bool
    @Binding var navigateToBarCodeView: Bool // Add this binding
    @Binding var navigateToPlayView: Bool // Add this binding
    @Binding var navigateToPersonalInfo: Bool // Add this binding
    @Binding var navigateToMyProfile: Bool // Add this binding
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        VStack(spacing: 30) {
            Text(languageManager.simplifiedString("access_my"))
                .font(.title2)
                .padding(.top, 8)
            
            if let user = authViewModel.currentUser {
                // User is logged in - show all buttons
                HStack(spacing: 32) {
                    Button(action: { 
                        showCenterPopup = false
                        navigateToBarCodeView = true
                    }) {
                        VStack(spacing: 8) {
                            ZStack {
                                Circle()
                                    .stroke(Color.black, lineWidth: 1)
                                    .frame(width: 60, height: 60)
                                Image(systemName: "creditcard")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 28, height: 28)
                            }
                            Text(languageManager.simplifiedString("digital_card"))
                                .font(.caption)
                        }
                    }
                    
                    Button(action: { 
                        showCenterPopup = false
                        navigateToMyProfile = true
                    }) {
                        VStack(spacing: 8) {
                            ZStack {
                                Circle()
                                    .stroke(Color.black, lineWidth: 1)
                                    .frame(width: 60, height: 60)
                                Image(systemName: "person.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 28, height: 28)
                            }
                            Text(languageManager.simplifiedString("my_profile"))
                                .font(.caption)
                        }
                    }
                    
                    Button(action: { 
                        showCenterPopup = false
                        navigateToPlayView = true
                    }) { // Make Live Score clickable
                        VStack(spacing: 8) {
                            ZStack {
                                Circle()
                                    .stroke(Color.black, lineWidth: 1)
                                    .frame(width: 60, height: 60)
                                Image(systemName: "chart.bar.xaxis")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 28, height: 28)
                            }
                            Text(languageManager.simplifiedString("live_score_popup"))
                                .font(.caption)
                        }
                    }
                }
            } else {
                // User is not logged in - show login prompt
                VStack(spacing: 20) {
                    Image(systemName: "lock.shield")
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                    
                    Text(languageManager.simplifiedString("login_required"))
                        .font(.title2)
                    
                    Text(languageManager.simplifiedString("please_login_to_access"))
                        .font(.body)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    NavigationLink(destination: LoginView().environmentObject(authViewModel)) {
                        Text(languageManager.simplifiedString("log_in_button"))
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                }
            }
            
            Button(action: { showCenterPopup = false }) {
                Circle()
                    .fill(Color(red: 0.8, green: 0.65, blue: 0.25))
                    .frame(width: 56, height: 56)
                    .overlay(
                        Image(systemName: "xmark")
                            .font(.title2)
                            .foregroundColor(.white)
                    )
            }
            .padding(.bottom, 20)
        }
        .frame(maxWidth: .infinity)
        .background(Color.white)
    }
}

// Helper for corner radius on specific corners
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape( RoundedCorner(radius: radius, corners: corners) )
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = 0.0
    var corners: UIRectCorner = .allCorners
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthViewModel())
        .environmentObject(LanguageManager())
}
