import SwiftUI

struct MyProfileView: View {
    @EnvironmentObject var languageManager: LanguageManager
    @State private var profile = PlayerProfile.sample
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header Section
                    ProfileHeaderSection(profile: profile)
                    
                    // Player Stats Section
                    PlayerStatsSection(profile: profile, languageManager: languageManager)
                    
                    // Tournaments Section
                    TournamentsSection(tournaments: profile.tournaments, languageManager: languageManager)
                    
                    // Venue Finals Section
                    VenueFinalsSection(venueFinals: profile.venueFinals, languageManager: languageManager)
                    
                    // Game History Section
                    GameHistorySection(gameHistory: profile.gameHistory, languageManager: languageManager)
                }
                .padding()
            }
            .navigationTitle(languageManager.simplifiedString("my_profile"))
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Profile Header Section
struct ProfileHeaderSection: View {
    let profile: PlayerProfile
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(profile.name)
                .font(.title)
            
            Text(profile.playerId)
                .font(.headline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// MARK: - Player Stats Section
struct PlayerStatsSection: View {
    let profile: PlayerProfile
    let languageManager: LanguageManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(languageManager.simplifiedString("player_statistics"))
                .font(.headline)
                .fontWeight(.semibold)
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                StatCard(title: languageManager.simplifiedString("rank"), value: "\(profile.rank)", color: .green)
                StatCard(title: languageManager.simplifiedString("total_times_played"), value: "\(profile.totalTimesPlayed)", color: .green)
                StatCard(title: languageManager.simplifiedString("total_games_last_month"), value: "\(profile.totalGamesLastMonth)", color: .green)
                StatCard(title: languageManager.simplifiedString("total_games_this_month"), value: "\(profile.totalGamesThisMonth)", color: .green)
                StatCard(title: languageManager.simplifiedString("total_hand_points"), value: String(format: "%.2f", profile.totalHandPoints), color: profile.totalHandPoints >= 0 ? .green : .red)
                StatCard(title: languageManager.simplifiedString("total_season_points"), value: String(format: "%.2f", profile.totalSeasonPoints), color: profile.totalSeasonPoints >= 0 ? .green : .red)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text(value)
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundColor(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white)
        .cornerRadius(8)
    }
}

// MARK: - Tournaments Section
struct TournamentsSection: View {
    let tournaments: [Tournament]
    let languageManager: LanguageManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(languageManager.simplifiedString("tournaments"))
                .font(.headline)
                .fontWeight(.semibold)
            
            ForEach(tournaments) { tournament in
                TournamentCard(tournament: tournament, languageManager: languageManager)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct TournamentCard: View {
    let tournament: Tournament
    let languageManager: LanguageManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(tournament.name)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Text(tournament.dates)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text("\(languageManager.simplifiedString("qualifying_period")) \(tournament.qualifyingPeriod)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            VStack(spacing: 8) {
                TournamentStatusRow(
                    rank: languageManager.simplifiedString("silver"),
                    status: tournament.silverStatus,
                    color: .gray
                )
                TournamentStatusRow(
                    rank: languageManager.simplifiedString("gold"),
                    status: tournament.goldStatus,
                    color: .yellow
                )
                TournamentStatusRow(
                    rank: languageManager.simplifiedString("platinum"),
                    status: tournament.platinumStatus,
                    color: .purple
                )
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(8)
    }
}

struct TournamentStatusRow: View {
    let rank: String
    let status: TournamentStatus
    let color: Color
    
    var body: some View {
        HStack {
            Text(rank)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(color)
                .frame(width: 80, alignment: .leading)
            
            Spacer()
            
            HStack(spacing: 8) {
                Image(systemName: status.isQualified ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .foregroundColor(status.isQualified ? .green : .red)
                
                Text("(\(status.currentGames) / \(status.requiredGames))")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

// MARK: - Venue Finals Section
struct VenueFinalsSection: View {
    let venueFinals: [VenueFinal]
    let languageManager: LanguageManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(languageManager.simplifiedString("venue_finals"))
                .font(.headline)
                .fontWeight(.semibold)
            
            ForEach(venueFinals) { venueFinal in
                VenueFinalRow(venueFinal: venueFinal)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct VenueFinalRow: View {
    let venueFinal: VenueFinal
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(venueFinal.name)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(venueFinal.date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            HStack(spacing: 8) {
                Image(systemName: venueFinal.isQualified ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .foregroundColor(venueFinal.isQualified ? .green : .red)
                
                Text("(\(venueFinal.currentGames) / \(venueFinal.requiredGames))")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Game History Section
struct GameHistorySection: View {
    let gameHistory: [GameHistory]
    let languageManager: LanguageManager
    @State private var displayedRows = 5
    @State private var isExpanded = false
    
    private var visibleGames: [GameHistory] {
        return Array(gameHistory.prefix(displayedRows))
    }
    
    private var canExpand: Bool {
        return displayedRows < gameHistory.count
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(languageManager.simplifiedString("recent_game_history"))
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                if canExpand {
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            if isExpanded {
                                displayedRows = 5
                                isExpanded = false
                            } else {
                                displayedRows = min(displayedRows + 5, gameHistory.count)
                                isExpanded = true
                            }
                        }
                    }) {
                        HStack(spacing: 4) {
                            Text(isExpanded ? languageManager.simplifiedString("show_less") : languageManager.simplifiedString("expand"))
                                .font(.caption)
                                .fontWeight(.medium)
                            
                            Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                                .font(.caption)
                        }
                        .foregroundColor(.blue)
                    }
                }
            }
            
            VStack(spacing: 0) {
                // Header Row
                HStack {
                    Text(languageManager.simplifiedString("date"))
                        .font(.caption)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text(languageManager.simplifiedString("venue"))
                        .font(.caption)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text(languageManager.simplifiedString("rank_label"))
                        .font(.caption)
                        .fontWeight(.semibold)
                        .frame(width: 60, alignment: .center)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color(.systemGray5))
                
                // Data Rows
                ForEach(Array(visibleGames.enumerated()), id: \.element.id) { index, game in
                    HStack {
                        Text(game.date)
                            .font(.caption)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Text(game.venue)
                            .font(.caption)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Text("\(game.rank)")
                            .font(.caption)
                            .frame(width: 60, alignment: .center)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white)
                    
                    if index < visibleGames.count - 1 {
                        Divider()
                    }
                }
            }
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(.systemGray4), lineWidth: 1)
            )
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// MARK: - Preview
struct MyProfileView_Previews: PreviewProvider {
    static var previews: some View {
        MyProfileView()
            .environmentObject(LanguageManager())
    }
}
