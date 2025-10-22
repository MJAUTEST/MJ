//
//  PlayViewModel.swift
//  mjtest
//
//  Created by apple on 27/4/2025.
//

import Foundation
import SwiftUI

class PlayViewModel: ObservableObject {
    @Published var sessionData: SessionData?
    @Published var errorMessage: String?
    @Published var isLoading = false
    
    // Mock data for testing
    var playerId: String = "MA0009637"
    var selectedSession: Int = 408
    
    // Player information for display
    let playerNames: [String: String] = [
        "MA0000001": "Alice Chen",
        "MA0009637": "Bob Smith", 
        "MA0016007": "Charlie Wong",
        "MA0016072": "Diana Lee"
    ]
    
    // Session information
    let sessionInfo: [Int: (date: String, venue: String, status: String)] = [
        408: ("2024-01-15", "St. George Leagues Club", "Completed"),
        409: ("2024-01-16", "Bankstown RSL", "In Progress"),
        410: ("2024-01-17", "Club Marconi", "Scheduled")
    ]
    
    func fetchSessionData(mjausId: String, sessionId: Int, roundNo: Int) async {
        isLoading = true
        errorMessage = nil
        
        // Simulate API call delay
        try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 second delay
        
        // Mock API response based on the provided data structure
        let mockResponse = SessionResponse(
            success: true,
            data: SessionData(
                inputMjausId: mjausId,
                sessionId: sessionId,
                roundNo: roundNo,
                tableIds: [4075, 4078],
                roundResults: generateMockRoundResults(roundNo: roundNo)
            )
        )
        
        DispatchQueue.main.async {
            self.sessionData = mockResponse.data
            self.isLoading = false
        }
    }
    
    private func generateMockRoundResults(roundNo: Int) -> [RoundResult] {
        // Generate realistic mock data based on the actual API structure
        // Each round has different realistic scores for variety
        
        let roundData: [Int: [(phase: String, tableId: String, scores: [String])]] = [
            1: [
                ("1", "4075", ["270", "-90", "-90", "-90"]),
                ("2", "4078", ["450", "-150", "-150", "-150"])
            ],
            2: [
                ("1", "4075", ["-50", "150", "-50", "-50"]),
                ("2", "4078", ["600", "-200", "-200", "-200"])
            ],
            3: [
                ("1", "4075", ["180", "-60", "-60", "-60"]),
                ("2", "4078", ["320", "-110", "-110", "-110"])
            ],
            4: [
                ("1", "4075", ["-80", "240", "-80", "-80"]),
                ("2", "4078", ["-120", "360", "-120", "-120"])
            ],
            5: [
                ("1", "4075", ["420", "-140", "-140", "-140"]),
                ("2", "4078", ["280", "-95", "-95", "-95"])
            ],
            6: [
                ("1", "4075", ["-200", "600", "-200", "-200"]),
                ("2", "4078", ["150", "-50", "-50", "-50"])
            ],
            7: [
                ("1", "4075", ["90", "-30", "-30", "-30"]),
                ("2", "4078", ["-60", "180", "-60", "-60"])
            ],
            8: [
                ("1", "4075", ["350", "-120", "-120", "-120"]),
                ("2", "4078", ["-90", "270", "-90", "-90"])
            ]
        ]
        
        guard let roundInfo = roundData[roundNo] else {
            return []
        }
        
        var results: [RoundResult] = []
        let playerIds = ["241", "242", "245", "246"]
        let memberIds = ["2", "3", "6", "7"]
        let mjausIds = ["MA0000001", "MA0009637", "MA0016007", "MA0016072"]
        
        for (index, round) in roundInfo.enumerated() {
            for (playerIndex, score) in round.scores.enumerated() {
                let resultId = "\(160 + roundNo * 10 + index * 4 + playerIndex)"
                results.append(RoundResult(
                    id: resultId,
                    tableId: round.tableId,
                    roundNo: "\(roundNo)",
                    playersId: playerIds[playerIndex],
                    scoreChange: score,
                    absent: "N",
                    phase: round.phase,
                    memberId: memberIds[playerIndex],
                    mjausId: mjausIds[playerIndex]
                ))
            }
        }
        
        return results
    }
    
    // Helper methods for display
    func getPlayerName(for mjausId: String) -> String {
        return playerNames[mjausId] ?? mjausId
    }
    
    func getSessionInfo(for sessionId: Int) -> (date: String, venue: String, status: String)? {
        return sessionInfo[sessionId]
    }
    
    func getCurrentPlayerName() -> String {
        return getPlayerName(for: playerId)
    }
    
    func getCurrentSessionInfo() -> (date: String, venue: String, status: String)? {
        return getSessionInfo(for: selectedSession)
    }
}