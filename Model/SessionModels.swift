import Foundation

// MARK: - Session Response Models
struct SessionResponse: Codable {
    let success: Bool
    let data: SessionData
}

struct SessionData: Codable {
    let inputMjausId: String
    let sessionId: Int
    let roundNo: Int
    let tableIds: [Int]
    let roundResults: [RoundResult]
    
    enum CodingKeys: String, CodingKey {
        case inputMjausId = "input_mjaus_id"
        case sessionId = "session_id"
        case roundNo = "round_no"
        case tableIds = "table_ids"
        case roundResults = "round_results"
    }
}

struct RoundResult: Codable, Identifiable {
    let id: String
    let tableId: String
    let roundNo: String
    let playersId: String
    let scoreChange: String
    let absent: String
    let phase: String
    let memberId: String
    let mjausId: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case tableId = "table_id"
        case roundNo = "round_no"
        case playersId = "players_id"
        case scoreChange = "score_change"
        case absent
        case phase
        case memberId = "member_id"
        case mjausId = "mjaus_id"
    }
    
    // Regular initializer for manual creation
    init(id: String, tableId: String, roundNo: String, playersId: String, scoreChange: String, absent: String, phase: String, memberId: String, mjausId: String) {
        self.id = id
        self.tableId = tableId
        self.roundNo = roundNo
        self.playersId = playersId
        self.scoreChange = scoreChange
        self.absent = absent
        self.phase = phase
        self.memberId = memberId
        self.mjausId = mjausId
    }
    
    // Custom initializer to handle potential missing or null values
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Handle id as either String or Int
        if let idInt = try? container.decode(Int.self, forKey: .id) {
            id = String(idInt)
        } else {
            id = try container.decode(String.self, forKey: .id)
        }
        
        tableId = try container.decode(String.self, forKey: .tableId)
        roundNo = try container.decode(String.self, forKey: .roundNo)
        playersId = try container.decode(String.self, forKey: .playersId)
        scoreChange = try container.decode(String.self, forKey: .scoreChange)
        absent = try container.decode(String.self, forKey: .absent)
        phase = try container.decode(String.self, forKey: .phase)
        memberId = try container.decode(String.self, forKey: .memberId)
        mjausId = try container.decode(String.self, forKey: .mjausId)
    }
}

// MARK: - Processed Data Models
struct PlayerScore {
    let mjausId: String
    let memberId: String
    let scoreChange: Int
    let phase: Int
    let tableId: String
}

struct PlayerRoundScores {
    let mjausId: String
    let memberId: String
    let roundScores: [Int] // Array of 8 scores (rounds 1-8 for the phase)
    let cumulativeScores: [Int] // Running totals
    let phase: Int
    let tableId: String
}

struct SessionSummary {
    let sessionId: Int
    let roundNo: Int
    let firstHalfScores: [PlayerScore]
    let secondHalfScores: [PlayerScore]
    let allPlayers: [String] // mjaus_ids
    let playerRoundScores: [PlayerRoundScores] // User's phase detailed data
    let phase1RoundScores: [PlayerRoundScores] // Phase 1 detailed data
    let phase2RoundScores: [PlayerRoundScores] // Phase 2 detailed data
} 