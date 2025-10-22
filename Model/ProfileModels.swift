import Foundation

// MARK: - Player Profile Models
struct PlayerProfile: Identifiable {
    let id = UUID()
    let name: String
    let playerId: String
    let rank: Int
    let totalTimesPlayed: Int
    let totalGamesLastMonth: Int
    let totalGamesThisMonth: Int
    let totalHandPoints: Double
    let totalSeasonPoints: Double
    let tournaments: [Tournament]
    let venueFinals: [VenueFinal]
    let gameHistory: [GameHistory]
}

struct Tournament: Identifiable {
    let id = UUID()
    let name: String
    let dates: String
    let qualifyingPeriod: String
    let silverStatus: TournamentStatus
    let goldStatus: TournamentStatus
    let platinumStatus: TournamentStatus
}

struct TournamentStatus {
    let isQualified: Bool
    let currentGames: Int
    let requiredGames: Int
}

struct VenueFinal: Identifiable {
    let id = UUID()
    let name: String
    let date: String
    let isQualified: Bool
    let currentGames: Int
    let requiredGames: Int
}

struct GameHistory: Identifiable {
    let id = UUID()
    let date: String
    let venue: String
    let rank: Int
}

// MARK: - Sample Data
extension PlayerProfile {
    static let sample = PlayerProfile(
        name: "Belen Rofe",
        playerId: "MA0019900",
        rank: 371,
        totalTimesPlayed: 171,
        totalGamesLastMonth: 18,
        totalGamesThisMonth: 9,
        totalHandPoints: -112695.00,
        totalSeasonPoints: 2816.20,
        tournaments: [
            Tournament(
                name: "Sydney $50,000 Mahjong Championships",
                dates: "12-15 October 2025",
                qualifyingPeriod: "1 June to 30 September",
                silverStatus: TournamentStatus(isQualified: true, currentGames: 74, requiredGames: 50),
                goldStatus: TournamentStatus(isQualified: false, currentGames: 74, requiredGames: 100),
                platinumStatus: TournamentStatus(isQualified: false, currentGames: 74, requiredGames: 150)
            ),
            Tournament(
                name: "Brisbane $50,000 Mahjong Festival",
                dates: "15-18 January 2026",
                qualifyingPeriod: "1 September to 31 December 2025",
                silverStatus: TournamentStatus(isQualified: false, currentGames: 9, requiredGames: 50),
                goldStatus: TournamentStatus(isQualified: false, currentGames: 9, requiredGames: 100),
                platinumStatus: TournamentStatus(isQualified: false, currentGames: 9, requiredGames: 150)
            )
        ],
        venueFinals: [
            VenueFinal(name: "$4,000 St. George", date: "2025-10-04", isQualified: false, currentGames: 8, requiredGames: 13),
            VenueFinal(name: "$3,000 Club Marconi", date: "2025-11-10", isQualified: false, currentGames: 0, requiredGames: 10),
            VenueFinal(name: "$4,000 Manly", date: "2025-11-09", isQualified: false, currentGames: 0, requiredGames: 6),
            VenueFinal(name: "$2,000 Bankstown RSL", date: "2025-11-12", isQualified: false, currentGames: 0, requiredGames: 8),
            VenueFinal(name: "$2,500 Club Blacktown", date: "2025-10-29", isQualified: false, currentGames: 0, requiredGames: 6),
            VenueFinal(name: "$2,000 Ingleburn", date: "2025-11-11", isQualified: false, currentGames: 0, requiredGames: 6)
        ],
        gameHistory: [
            GameHistory(date: "12-09-2025", venue: "St. George Leagues Club Friday Morning", rank: 114),
            GameHistory(date: "12-09-2025", venue: "St. George Leagues Club Friday Afternoon", rank: 130),
            GameHistory(date: "08-09-2025", venue: "St. George Leagues Club Monday Afternoon", rank: 107),
            GameHistory(date: "07-09-2025", venue: "Bankstown RSL Evening Session", rank: 95),
            GameHistory(date: "06-09-2025", venue: "Club Marconi Morning Tournament", rank: 142),
            GameHistory(date: "05-09-2025", venue: "Manly Leagues Club Afternoon", rank: 88),
            GameHistory(date: "04-09-2025", venue: "Ingleburn RSL Evening Session", rank: 156),
            GameHistory(date: "03-09-2025", venue: "Club Blacktown Morning Session", rank: 73),
            GameHistory(date: "02-09-2025", venue: "St. George Leagues Club Evening", rank: 119),
            GameHistory(date: "01-09-2025", venue: "Bankstown RSL Morning Tournament", rank: 134),
            GameHistory(date: "31-08-2025", venue: "Club Marconi Evening Session", rank: 97),
            GameHistory(date: "30-08-2025", venue: "Manly Leagues Club Morning", rank: 168)
        ]
    )
}
