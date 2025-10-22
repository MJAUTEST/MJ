//
//  OfferView.swift
//  mjtest
//
//  Created by apple on 27/4/2025.
//

import SwiftUI

struct OfferView: View {
    @State private var coupons: [Coupon] = []
    @State private var isLoading = false
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        NavigationView {
            if let user = authViewModel.currentUser {
                // User is logged in - show offers
                VStack(spacing: 0) {
                    // Custom Navigation Bar
                    VStack(spacing: 0) {
                        Spacer().frame(height: 15)
                        Text(languageManager.simplifiedString("offers_title"))
                            .font(.title2)
                            .padding(.top, 8)
                            .padding(.bottom, 8)
                    }
                    .background(Color.white)
                    
                    // Coupons List
                    couponsListView
                }
                .navigationBarHidden(true) // Hide default navigation bar
                .onAppear {
                    loadCoupons()
                }
            } else {
                // User is not logged in - show login prompt
                VStack(spacing: 0) {
                    // Custom Navigation Bar
                    VStack(spacing: 0) {
                        Spacer().frame(height: 15)
                        Text(languageManager.simplifiedString("offers_title"))
                            .font(.title2)
                            .padding(.top, 8)
                            .padding(.bottom, 8)
                    }
                    .background(Color.white)
                    
                    // Banner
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
                        Button(action: {}) {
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
                            NavigationLink(destination: LoginView().environmentObject(authViewModel)) {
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
                    
                    Spacer()
                }
                .navigationBarHidden(true) // Hide default navigation bar
            }
        }
    }
    
    // MARK: - Coupons List View
    private var couponsListView: some View {
        Group {
            if isLoading {
                loadingView
            } else if activeCoupons.isEmpty {
                emptyStateView
            } else {
                couponsList
            }
        }
    }
    
    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.5)
            Text(languageManager.simplifiedString("loading_offers"))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 16) {
            Image(systemName: "ticket")
                .font(.system(size: 50))
                .foregroundColor(.gray)
            
            Text(languageManager.simplifiedString("no_active_offers"))
                .font(.headline)
                .fontWeight(.medium)
            
            Text(languageManager.simplifiedString("check_back_later"))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
    
    private var couponsList: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(activeCoupons, id: \.id) { coupon in
                    SimpleCouponCard(coupon: coupon)
                        .environmentObject(languageManager)
                }
            }
            .padding()
        }
    }
    
    // MARK: - Helper Functions
    private func loadCoupons() {
        isLoading = true
        
        // Simulate API call delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            // Mock data - replace with actual API call
            self.coupons = self.generateMockCoupons()
            self.isLoading = false
        }
    }
    
    private var activeCoupons: [Coupon] {
        return coupons.filter { $0.isActive && !$0.isUsed && !$0.isExpired }
    }
    
    private func generateMockCoupons() -> [Coupon] {
        return [
            Coupon(
                id: "1",
                title: "Welcome Bonus",
                description: "Get 50% off your first game session",
                discount: "50% OFF",
                validUntil: Calendar.current.date(byAdding: .day, value: 7, to: Date()) ?? Date(),
                isActive: true,
                isUsed: false,
                isExpired: false,
                code: "WELCOME50"
            ),
            Coupon(
                id: "2",
                title: "Weekend Special",
                description: "Free entry to weekend tournaments",
                discount: "FREE ENTRY",
                validUntil: Calendar.current.date(byAdding: .day, value: 3, to: Date()) ?? Date(),
                isActive: true,
                isUsed: false,
                isExpired: false,
                code: "WEEKEND"
            ),
            Coupon(
                id: "3",
                title: "Loyalty Reward",
                description: "20% off all sessions this month",
                discount: "20% OFF",
                validUntil: Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date(),
                isActive: false,
                isUsed: false,
                isExpired: true,
                code: "LOYALTY20"
            ),
            Coupon(
                id: "4",
                title: "Referral Bonus",
                description: "Bring a friend and get free session",
                discount: "FREE SESSION",
                validUntil: Calendar.current.date(byAdding: .day, value: 14, to: Date()) ?? Date(),
                isActive: true,
                isUsed: true,
                isExpired: false,
                code: "REFER"
            )
        ]
    }
}

// MARK: - Simple Coupon Card
struct SimpleCouponCard: View {
    let coupon: Coupon
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(coupon.title)
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
            
            Text(coupon.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(2)
            
            HStack {
                Image(systemName: "calendar")
                    .foregroundColor(.blue)
                Text("\(languageManager.simplifiedString("valid_until")) \(formatDate(coupon.validUntil))")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Spacer()
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        // Set locale based on language selection
        if languageManager.currentLanguage == .simplifiedChinese {
            formatter.locale = Locale(identifier: "zh_CN")
        } else {
            formatter.locale = Locale(identifier: "en_US")
        }
        return formatter.string(from: date)
    }
}

// MARK: - Coupon Model
struct Coupon: Identifiable {
    let id: String
    let title: String
    let description: String
    let discount: String
    let validUntil: Date
    let isActive: Bool
    let isUsed: Bool
    let isExpired: Bool
    let code: String
}

#Preview {
    OfferView()
        .environmentObject(AuthViewModel())
        .environmentObject(LanguageManager())
} 
