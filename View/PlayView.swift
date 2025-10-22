//
//  PlayView.swift
//  mjtest
//
//  Created by apple on 27/4/2025.
//

import SwiftUI

struct PlayView: View {
    @StateObject private var viewModel = PlayViewModel()
    @State private var allRoundsData: [SessionData] = []
    @State private var isLoadingAllRounds = false
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Custom Navigation Bar
                VStack(spacing: 0) {
                    Spacer().frame(height: 15)
                    Text(languageManager.simplifiedString("mahjong_results"))
                        .font(.title2)
                        .padding(.top, 8)
                    Divider().padding(.top, 8)
                }
                .background(Color.white)
                
                // Game Results Content
                ScrollView {
                    VStack(spacing: 20) {
                        
                        // Session Info Header
                        if let sessionInfo = viewModel.getCurrentSessionInfo() {
                            sessionInfoHeader(sessionInfo: sessionInfo)
                        }
                        
                        // Loading State
                        if isLoadingAllRounds {
                            loadingView
                        } else if let errorMessage = viewModel.errorMessage {
                            errorView(message: errorMessage)
                        } else if !allRoundsData.isEmpty {
                            // Results Tables
                            resultsTablesSection
                        } else {
                            // Initial State
                            initialView
                        }
                    }
                    .padding()
                }
            }
            .navigationBarHidden(true) // Hide default navigation bar
            .onAppear {
                Task {
                    await loadAllRoundsData()
                }
            }
        }
    }
    
    
    // MARK: - Load All Rounds Data
    private func loadAllRoundsData() async {
        isLoadingAllRounds = true
        allRoundsData = []
        
        // Try to load data for rounds 1-8
        for round in 1...8 {
            await viewModel.fetchSessionData(
                mjausId: viewModel.playerId,
                sessionId: viewModel.selectedSession,
                roundNo: round
            )
            
            if let sessionData = viewModel.sessionData {
                allRoundsData.append(sessionData)
            }
        }
        
        isLoadingAllRounds = false
    }

    // MARK: - Results Tables Section
    private var resultsTablesSection: some View {
        VStack(spacing: 24) {
            // First Half Table
            firstHalfTable
            
            // Second Half Table
            secondHalfTable
        }
    }
    
    // MARK: - First Half Table
    private var firstHalfTable: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(languageManager.simplifiedString("first_half_results"))
                    .font(.headline)
                    .fontWeight(.bold)
                Spacer()
                Button(languageManager.simplifiedString("refresh")) {
                    Task {
                        await loadAllRoundsData()
                    }
                }
                .foregroundColor(.blue)
                .font(.subheadline)
            }
            
            // Table Header
            HStack {
                Text(languageManager.simplifiedString("round"))
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .frame(width: 60, alignment: .leading)
                
                ForEach(getUniquePlayers(phase: "1"), id: \.self) { playerId in
                    Text(viewModel.getPlayerName(for: playerId))
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(playerId == viewModel.playerId ? .blue : .primary)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.systemGray5))
            .cornerRadius(8)
            
            // Table Rows
            LazyVStack(spacing: 8) {
                ForEach(allRoundsData, id: \.roundNo) { sessionData in
                    if hasPhaseData(sessionData: sessionData, phase: "1") {
                        FirstHalfTableRow(
                            sessionData: sessionData,
                            players: getUniquePlayers(phase: "1"),
                            currentPlayerId: viewModel.playerId
                        )
                    }
                }
                
                // Total Row
                FirstHalfTotalRow(
                    allRoundsData: allRoundsData,
                    players: getUniquePlayers(phase: "1"),
                    currentPlayerId: viewModel.playerId
                )
                .environmentObject(languageManager)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
    
    // MARK: - Second Half Table
    private var secondHalfTable: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(languageManager.simplifiedString("second_half_results"))
                    .font(.headline)
                    .fontWeight(.bold)
                Spacer()
            }
            
            // Table Header
            HStack {
                Text(languageManager.simplifiedString("round"))
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .frame(width: 60, alignment: .leading)
                
                ForEach(getUniquePlayers(phase: "2"), id: \.self) { playerId in
                    Text(viewModel.getPlayerName(for: playerId))
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(playerId == viewModel.playerId ? .blue : .primary)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.systemGray5))
            .cornerRadius(8)
            
            // Table Rows
            LazyVStack(spacing: 8) {
                ForEach(allRoundsData, id: \.roundNo) { sessionData in
                    if hasPhaseData(sessionData: sessionData, phase: "2") {
                        SecondHalfTableRow(
                            sessionData: sessionData,
                            players: getUniquePlayers(phase: "2"),
                            currentPlayerId: viewModel.playerId
                        )
                    }
                }
                
                // Total Row
                SecondHalfTotalRow(
                    allRoundsData: allRoundsData,
                    players: getUniquePlayers(phase: "2"),
                    currentPlayerId: viewModel.playerId
                )
                .environmentObject(languageManager)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
    
    // MARK: - Helper Functions
    private func getUniquePlayers(phase: String) -> [String] {
        var players: Set<String> = []
        for sessionData in allRoundsData {
            let phaseResults = sessionData.roundResults.filter { $0.phase == phase }
            for result in phaseResults {
                players.insert(result.mjausId)
            }
        }
        return Array(players).sorted()
    }
    
    private func hasPhaseData(sessionData: SessionData, phase: String) -> Bool {
        return !sessionData.roundResults.filter { $0.phase == phase }.isEmpty
    }
    
    // MARK: - Loading View
    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.5)
            Text(languageManager.simplifiedString("loading_all_rounds"))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
    
    // MARK: - Error View
    private func errorView(message: String) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 50))
                .foregroundColor(.orange)
            
            Text(languageManager.simplifiedString("error"))
                .font(.headline)
                .fontWeight(.bold)
            
            Text(message)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            
            Button(languageManager.simplifiedString("retry")) {
                Task {
                    await loadAllRoundsData()
                }
            }
            .foregroundColor(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(Color.blue)
            .cornerRadius(8)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    // MARK: - Session Info Header
    private func sessionInfoHeader(sessionInfo: (date: String, venue: String, status: String)) -> some View {
        VStack(spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Session \(viewModel.selectedSession)")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Text(sessionInfo.venue)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text(sessionInfo.date)
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    Text(sessionInfo.status)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(sessionInfo.status == "Completed" ? Color.green.opacity(0.2) : Color.orange.opacity(0.2))
                        .foregroundColor(sessionInfo.status == "Completed" ? .green : .orange)
                        .cornerRadius(4)
                }
            }
            
            Divider()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    // MARK: - Initial View
    private var initialView: some View {
        VStack(spacing: 16) {
            Image(systemName: "gamecontroller")
                .font(.system(size: 50))
                .foregroundColor(.blue)
            
            Text(languageManager.simplifiedString("loading_session_data"))
                .font(.headline)
                .fontWeight(.medium)
            
            Text(languageManager.simplifiedString("fetching_results"))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

// MARK: - First Half Table Row
struct FirstHalfTableRow: View {
    let sessionData: SessionData
    let players: [String]
    let currentPlayerId: String
    
    var body: some View {
        HStack {
            // Round number
            Text("\(sessionData.roundNo)")
                .font(.subheadline)
                .fontWeight(.medium)
                .frame(width: 60, alignment: .leading)
            
            // Player scores
            ForEach(players, id: \.self) { playerId in
                let score = getPlayerScore(playerId: playerId, phase: "1")
                Text(score != nil ? "\(score!)" : "-")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(getScoreColor(score: score))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 4)
                    .background(playerId == currentPlayerId ? Color.blue.opacity(0.1) : Color.clear)
                    .cornerRadius(4)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
    
    private func getPlayerScore(playerId: String, phase: String) -> Int? {
        let results = sessionData.roundResults.filter { 
            $0.mjausId == playerId && $0.phase == phase 
        }
        guard let result = results.first else { return nil }
        return Int(result.scoreChange)
    }
    
    private func getScoreColor(score: Int?) -> Color {
        guard let score = score else { return .secondary }
        return score >= 0 ? .green : .red
    }
}

// MARK: - First Half Total Row
struct FirstHalfTotalRow: View {
    let allRoundsData: [SessionData]
    let players: [String]
    let currentPlayerId: String
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        HStack {
            // Total label
            Text(languageManager.simplifiedString("total"))
                .font(.subheadline)
                .fontWeight(.bold)
                .frame(width: 60, alignment: .leading)
            
            // Player total scores
            ForEach(players, id: \.self) { playerId in
                let totalScore = calculateTotalScore(playerId: playerId, phase: "1")
                Text("\(totalScore)")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(getScoreColor(score: totalScore))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(playerId == currentPlayerId ? Color.blue.opacity(0.2) : Color(.systemGray5))
                    .cornerRadius(6)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color(.systemGray4))
        .cornerRadius(8)
    }
    
    private func calculateTotalScore(playerId: String, phase: String) -> Int {
        var total = 0
        for sessionData in allRoundsData {
            let results = sessionData.roundResults.filter { 
                $0.mjausId == playerId && $0.phase == phase 
            }
            for result in results {
                total += Int(result.scoreChange) ?? 0
            }
        }
        return total
    }
    
    private func getScoreColor(score: Int) -> Color {
        return score >= 0 ? .green : .red
    }
}

// MARK: - Second Half Table Row
struct SecondHalfTableRow: View {
    let sessionData: SessionData
    let players: [String]
    let currentPlayerId: String
    
    var body: some View {
        HStack {
            // Round number
            Text("\(sessionData.roundNo)")
                .font(.subheadline)
                .fontWeight(.medium)
                .frame(width: 60, alignment: .leading)
            
            // Player scores
            ForEach(players, id: \.self) { playerId in
                let score = getPlayerScore(playerId: playerId, phase: "2")
                Text(score != nil ? "\(score!)" : "-")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(getScoreColor(score: score))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 4)
                    .background(playerId == currentPlayerId ? Color.blue.opacity(0.1) : Color.clear)
                    .cornerRadius(4)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
    
    private func getPlayerScore(playerId: String, phase: String) -> Int? {
        let results = sessionData.roundResults.filter { 
            $0.mjausId == playerId && $0.phase == phase 
        }
        guard let result = results.first else { return nil }
        return Int(result.scoreChange)
    }
    
    private func getScoreColor(score: Int?) -> Color {
        guard let score = score else { return .secondary }
        return score >= 0 ? .green : .red
    }
}

// MARK: - Second Half Total Row
struct SecondHalfTotalRow: View {
    let allRoundsData: [SessionData]
    let players: [String]
    let currentPlayerId: String
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        HStack {
            // Total label
            Text(languageManager.simplifiedString("total"))
                .font(.subheadline)
                .fontWeight(.bold)
                .frame(width: 60, alignment: .leading)
            
            // Player total scores
            ForEach(players, id: \.self) { playerId in
                let totalScore = calculateTotalScore(playerId: playerId, phase: "2")
                Text("\(totalScore)")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(getScoreColor(score: totalScore))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(playerId == currentPlayerId ? Color.blue.opacity(0.2) : Color(.systemGray5))
                    .cornerRadius(6)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color(.systemGray4))
        .cornerRadius(8)
    }
    
    private func calculateTotalScore(playerId: String, phase: String) -> Int {
        var total = 0
        for sessionData in allRoundsData {
            let results = sessionData.roundResults.filter { 
                $0.mjausId == playerId && $0.phase == phase 
            }
            for result in results {
                total += Int(result.scoreChange) ?? 0
            }
        }
        return total
    }
    
    private func getScoreColor(score: Int) -> Color {
        return score >= 0 ? .green : .red
    }
}

// MARK: - Supporting Views
struct InfoCard: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(value)
                .font(.headline)
                .fontWeight(.bold)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(Color(.systemBackground))
        .cornerRadius(8)
    }
}

#Preview {
    PlayView()
        .environmentObject(AuthViewModel())
        .environmentObject(LanguageManager())
}
