import SwiftUI

struct BarCodeView: View {
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    
    // Games played is now managed by AuthViewModel
    @State private var isLoadingStats = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Spacer()
                VStack(spacing: 4) {
                    Image(systemName: "creditcard")
                        .font(.system(size: 40))
                        .foregroundColor(.white)
                        .opacity(0.9)
                        
                    Text(languageManager.simplifiedString("my_digital_card"))
                        .font(.headline)
                        .foregroundColor(.white)
                        .opacity(0.8)
                }
                Spacer()
            }
            .padding(.top, 25)
            .padding(.bottom, 30)
       
            
            if let user = viewModel.currentUser {
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.white)
                        .shadow(radius: 8)
                    VStack(spacing: 0) {
                        // Name and Account ID
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(languageManager.simplifiedString("hello"))
                                    .font(.system(size: 23, weight: .regular, design: .default))
                                    .foregroundColor(.gray)
                                Text(user.name)
                                    .font(.system(size: 23, weight: .regular, design: .default))
                                    .foregroundColor(.black)
                            }
                            Spacer()
                            VStack(alignment: .trailing, spacing: 2) {
                                Text(languageManager.simplifiedString("account_id"))
                                    .font(.system(size: 23, weight: .regular, design: .default))
                                    .foregroundColor(.gray)
                                Text(user.number)
                                    .font(.system(size: 23, weight: .regular, design: .default))
                                    .foregroundColor(.black)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, -40)
                        
                        // Gold Card Image
                        Image("black")
                            .resizable()
                            .frame(width: 250, height: 150)
                            .cornerRadius(15)
                            .padding(.top, 24)
                            .padding(.vertical, 12)
                        
                        // Barcode
                        if let image = BarCodeViewModel.generateBarcode(from: user.number) {
                            Image(uiImage: image)
                                .interpolation(.none)
                                .resizable()
                                .frame(width: 300, height: 80)
                                .padding(.vertical, 10)
                        } else {
                            Text(languageManager.simplifiedString("could_not_generate_barcode"))
                                .foregroundColor(.red)
                        }
                        
                        // Player Statistics Section
                        playerStatisticsSection
                        
                    }
                }
                .padding(.horizontal)
                .padding(.top, -24)
            } else {
                VStack(spacing: 20) {
                    Text(languageManager.simplifiedString("please_login_to_view"))
                        .font(.headline)
                    NavigationLink(destination: LoginView().environmentObject(viewModel)) {
                        Text(languageManager.simplifiedString("log_in"))
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(8)
                    }
                }
                .padding()
            }
        }
        .background(
            LinearGradient(gradient: Gradient(colors: [Color(red: 0.85, green: 0.7, blue: 0.3), Color(red: 0.95, green: 0.85, blue: 0.5)]), startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
        )
        .onAppear {
            loadPlayerStatistics()
        }
    }
    
    // MARK: - Player Statistics Section
    private var playerStatisticsSection: some View {
        VStack(spacing: 16) {
            // Divider
            Divider()
                .background(Color(.systemGray4))
                .padding(.horizontal)
            
            // Statistics Header
            HStack {
                Text(languageManager.simplifiedString("player_statistics"))
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                Spacer()
            }
            .padding(.horizontal)
            
            // Current Rank and Games Played
            HStack(spacing: 20) {
                // Current Rank
                VStack(spacing: 8) {
                    Text(languageManager.simplifiedString("current_rank"))
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.gray)
                    
                    HStack(spacing: 8) {
                        Image(systemName: rankIcon)
                            .font(.title2)
                            .foregroundColor(rankColor)
                        
                        Text(currentRank)
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.black)
                    }
                }
                .frame(maxWidth: .infinity)
                
                // Games Played
                VStack(spacing: 8) {
                    Text(languageManager.simplifiedString("games_played"))
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.gray)
                    
                    Text("\(viewModel.totalGamesPlayed)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                }
                .frame(maxWidth: .infinity)
            }
            .padding(.horizontal)
            
            // Progress to Next Rank
            if !isMaxRank {
                VStack(spacing: 8) {
                    HStack {
                        Text("\(languageManager.simplifiedString("progress_to")) \(nextRank.uppercased())")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.gray)
                        Spacer()
                        Text("\(gamesToNextRank) \(languageManager.simplifiedString("games_more"))")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.gray)
                    }
                    
                    // Progress Bar
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Rectangle()
                                .fill(Color(.systemGray5))
                                .frame(height: 8)
                                .cornerRadius(4)
                            
                            Rectangle()
                                .fill(rankColor)
                                .frame(width: progressWidth(in: geometry), height: 8)
                                .cornerRadius(4)
                        }
                    }
                    .frame(height: 8)
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical, 16)
    }
    
    // MARK: - Helper Functions
    private func loadPlayerStatistics() {
        isLoadingStats = true
        // Simulate API call to load player statistics
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            // In a real app, you would fetch this from your API
            // self.totalGamesPlayed = fetchedData.totalGames
            self.isLoadingStats = false
        }
    }
    
    private var currentRank: String {
        if viewModel.totalGamesPlayed < 50 {
            return languageManager.simplifiedString("silver")
        } else if viewModel.totalGamesPlayed < 150 {
            return languageManager.simplifiedString("gold")
        } else {
            return languageManager.simplifiedString("platinum")
        }
    }
    
    private var nextRank: String {
        if viewModel.totalGamesPlayed < 50 {
            return languageManager.simplifiedString("gold")
        } else if viewModel.totalGamesPlayed < 150 {
            return languageManager.simplifiedString("platinum")
        } else {
            return languageManager.simplifiedString("platinum") // Max rank reached
        }
    }
    
    private var isMaxRank: Bool {
        return viewModel.totalGamesPlayed >= 150
    }
    
    private var gamesToNextRank: Int {
        if viewModel.totalGamesPlayed < 50 {
            return 50 - viewModel.totalGamesPlayed
        } else if viewModel.totalGamesPlayed < 150 {
            return 150 - viewModel.totalGamesPlayed
        } else {
            return 0
        }
    }
    
    private var rankIcon: String {
        if viewModel.totalGamesPlayed < 50 {
            return "medal"
        } else if viewModel.totalGamesPlayed < 150 {
            return "medal.fill"
        } else {
            return "crown.fill"
        }
    }
    
    private var rankColor: Color {
        if viewModel.totalGamesPlayed < 50 {
            return Color(.systemGray)
        } else if viewModel.totalGamesPlayed < 150 {
            return Color.yellow
        } else {
            return Color.blue
        }
    }
    
    private func progressWidth(in geometry: GeometryProxy) -> CGFloat {
        let totalWidth = geometry.size.width
        let progress: Double
        
        if viewModel.totalGamesPlayed < 50 {
            progress = Double(viewModel.totalGamesPlayed) / 50.0
        } else if viewModel.totalGamesPlayed < 150 {
            progress = Double(viewModel.totalGamesPlayed - 50) / 100.0
        } else {
            progress = 1.0
        }
        
        return totalWidth * progress
    }
}

#Preview {
    BarCodeView()
        .environmentObject(AuthViewModel())
        .environmentObject(LanguageManager())
}
