//
//  AuthViewModel.swift
//  mjtest
//
//  Created by apple on 27/4/2025.
//

import Foundation
import SwiftUI

@MainActor
class AuthViewModel: ObservableObject {
    @Published var userSession: String? // User session ID
    @Published var currentUser: User?
    @Published var totalGamesPlayed: Int = 35 // Games played for current user
    
    // Mock users for testing with their games played
    private let mockUsers: [String: (password: String, user: User, gamesPlayed: Int)] = [
        "test@example.com": (
            password: "password123",
            user: User(
                id: "mock-user-1",
                name: "Test User",
                email: "test@example.com",
                bod: Calendar.current.date(byAdding: .year, value: -25, to: Date()) ?? Date(),
                number: "TEST001"
            ),
            gamesPlayed: 70 // Gold rank (50-149 games)
        ),
        "admin@example.com": (
            password: "admin123",
            user: User(
                id: "mock-user-2",
                name: "Admin User",
                email: "admin@example.com",
                bod: Calendar.current.date(byAdding: .year, value: -30, to: Date()) ?? Date(),
                number: "ADMIN001"
            ),
            gamesPlayed: 25 // Silver rank (< 50 games)
        ),
        "demo@example.com": (
            password: "demo123",
            user: User(
                id: "mock-user-3",
                name: "Demo User",
                email: "demo@example.com",
                bod: Calendar.current.date(byAdding: .year, value: -28, to: Date()) ?? Date(),
                number: "DEMO001"
            ),
            gamesPlayed: 175 // Platinum rank (≥ 150 games)
        )
    ]
    
    init() {
        // Check if user is already signed in (using UserDefaults for persistence)
        if let savedUserId = UserDefaults.standard.string(forKey: "currentUserId"),
           let savedUser = UserDefaults.standard.data(forKey: "currentUser"),
           let user = try? JSONDecoder().decode(User.self, from: savedUser) {
            self.userSession = savedUserId
            self.currentUser = user
            
            // Load games played for the user
            if let savedGames = UserDefaults.standard.object(forKey: "totalGamesPlayed") as? Int {
                self.totalGamesPlayed = savedGames
            } else {
                // Find the user in mockUsers and set their games played
                for (_, userData) in mockUsers {
                    if userData.user.id == savedUserId {
                        self.totalGamesPlayed = userData.gamesPlayed
                        break
                    }
                }
            }
        }
    }
    
    func signIn(withEmail email: String, password: String) async throws {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        
        guard let userData = mockUsers[email] else {
            throw AuthError.userNotFound
        }
        
        guard userData.password == password else {
            throw AuthError.invalidPassword
        }
        
        // Set user session, current user, and games played
        self.userSession = userData.user.id
        self.currentUser = userData.user
        self.totalGamesPlayed = userData.gamesPlayed
        
        // Save to UserDefaults for persistence
        UserDefaults.standard.set(userData.user.id, forKey: "currentUserId")
        UserDefaults.standard.set(userData.gamesPlayed, forKey: "totalGamesPlayed")
        if let userData = try? JSONEncoder().encode(userData.user) {
            UserDefaults.standard.set(userData, forKey: "currentUser")
        }
    }
    
    func createUser(withEmail email: String, password: String, name: String, bod: Date, memberNumber: String) async throws {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        
        // Check if user already exists
        if mockUsers[email] != nil {
            throw AuthError.userAlreadyExists
        }
        
        // Create new user
        let newUser = User(
            id: "mock-user-\(UUID().uuidString)",
            name: name,
            email: email,
            bod: bod,
            number: memberNumber
        )
        
        // Set user session, current user, and default games played
        self.userSession = newUser.id
        self.currentUser = newUser
        self.totalGamesPlayed = 0 // New users start with 0 games
        
        // Save to UserDefaults for persistence
        UserDefaults.standard.set(newUser.id, forKey: "currentUserId")
        UserDefaults.standard.set(0, forKey: "totalGamesPlayed")
        if let userData = try? JSONEncoder().encode(newUser) {
            UserDefaults.standard.set(userData, forKey: "currentUser")
        }
    }
    
    func signOut() {
        self.userSession = nil
        self.currentUser = nil
        self.totalGamesPlayed = 35 // Reset to default
        
        // Clear UserDefaults
        UserDefaults.standard.removeObject(forKey: "currentUserId")
        UserDefaults.standard.removeObject(forKey: "currentUser")
        UserDefaults.standard.removeObject(forKey: "totalGamesPlayed")
    }
    
    // MARK: - Testing Helper Methods
    func updateGamesPlayed(_ games: Int) {
        self.totalGamesPlayed = games
        UserDefaults.standard.set(games, forKey: "totalGamesPlayed")
    }
}

// MARK: - Auth Errors
enum AuthError: LocalizedError {
    case userNotFound
    case invalidPassword
    case userAlreadyExists
    case networkError
    
    var errorDescription: String? {
        switch self {
        case .userNotFound:
            return "User not found. Please check your email."
        case .invalidPassword:
            return "Invalid password. Please try again."
        case .userAlreadyExists:
            return "User already exists with this email."
        case .networkError:
            return "Network error. Please try again."
        }
    }
}
