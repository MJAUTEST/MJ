//
//  EventView.swift
//  mjtest
//
//  Created by apple on 27/4/2025.
//

import SwiftUI

struct EventView: View {
    @State private var selectedDate = Date()
    @State private var events: [EventData] = []
    @State private var isLoading = false
    @EnvironmentObject var languageManager: LanguageManager
    
    // Filter states
    @State private var selectedState = "ALL"
    @State private var selectedDay = "MON"
    @State private var selectedSort = "REGION"
    
    // Popup state
    @State private var selectedEvent: EventData?
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE"
        // Set locale based on language selection
        if languageManager.currentLanguage == .simplifiedChinese {
            formatter.locale = Locale(identifier: "zh_CN")
        } else {
            formatter.locale = Locale(identifier: "en_US")
        }
        return formatter
    }
    
    private var dayFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        // Set locale based on language selection
        if languageManager.currentLanguage == .simplifiedChinese {
            formatter.locale = Locale(identifier: "zh_CN")
        } else {
            formatter.locale = Locale(identifier: "en_US")
        }
        return formatter
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Custom Navigation Bar
                VStack(spacing: 0) {
                    Spacer().frame(height: 15)
                    Text(languageManager.simplifiedString("events_title"))
                        .font(.title2)
                        .padding(.top, 8)
                    Divider().padding(.top, 8)
                }
                .background(Color.white)
                
                // Date Selector
                dateSelectorView
                
                // Filter Buttons
                filterButtonsView
                
                // Events Table
                eventsTableView
            }
            .navigationBarHidden(true)
            .onAppear {
                loadEventsForSelectedDate()
            }
            .onChange(of: selectedDate) { _ in
                loadEventsForSelectedDate()
            }
            .onChange(of: languageManager.currentLanguage) { _ in
                // Refresh the view when language changes to update date formatting
            }
            .sheet(item: $selectedEvent) { event in
                EventDetailPopup(event: event)
                    .environmentObject(languageManager)
            }
        }
    }
    

    
    // MARK: - Date Selector View
    private var dateSelectorView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(0..<7, id: \.self) { index in
                    let date = Calendar.current.date(byAdding: .day, value: index, to: Date()) ?? Date()
                    DateButton(
                        dayName: dateFormatter.string(from: date).uppercased(),
                        dayNumber: dayFormatter.string(from: date),
                        isSelected: Calendar.current.isDate(date, inSameDayAs: selectedDate)
                    ) {
                        selectedDate = date
                        loadEventsForSelectedDate()
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
        .background(Color.white)
    }
    
    // MARK: - Filter Buttons View
    private var filterButtonsView: some View {
        VStack(spacing: 12) {
            // State/Region Filters
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(["ALL", "NSW", "QLD", "VIC"], id: \.self) { state in
                        FilterButton(
                            title: state,
                            isSelected: selectedState == state
                        ) {
                            selectedState = state
                        }
                    }
                }
                .padding(.horizontal, 16)
            }
            
            // Sort Options
            HStack(spacing: 8) {
                ForEach(["REGION"], id: \.self) { sort in
                    FilterButton(
                        title: sort,
                        isSelected: selectedSort == sort
                    ) {
                        selectedSort = sort
                    }
                }
                Spacer()
            }
            .padding(.horizontal, 16)
        }
        .padding(.vertical, 8)
        .background(Color.white)
    }
    
    // MARK: - Events Table View
    private var eventsTableView: some View {
        VStack(spacing: 0) {
            // Table Header
            HStack(spacing: 0) {
                Text(languageManager.simplifiedString("region"))
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                
                Text(languageManager.simplifiedString("venue"))
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                
                Text(languageManager.simplifiedString("start"))
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                
                Text(languageManager.simplifiedString("entry"))
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
            }
            .padding(.vertical, 8)
            .background(Color.green)
            
            // Table Content
            if isLoading {
                loadingView
            } else if events.isEmpty {
                emptyStateView
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(Array(events.enumerated()), id: \.offset) { index, event in
                            EventTableRow(event: event, rowIndex: index) {
                                selectedEvent = event
                            }
                            if index < events.count - 1 {
                                Divider()
                                    .background(Color(.systemGray4))
                            }
                        }
                    }
                }
            }
        }
        .background(Color.white)
    }
    
    private var loadingView: some View {
        VStack {
            ProgressView()
                .scaleEffect(1.2)
            Text(languageManager.simplifiedString("loading"))
                .foregroundColor(.gray)
                .padding(.top, 8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.top, 100)
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 16) {
            Image(systemName: "calendar.badge.exclamationmark")
                .font(.system(size: 48))
                .foregroundColor(.gray)
            Text(languageManager.simplifiedString("no_events"))
                .font(.headline)
                .foregroundColor(.gray)
            Text(languageManager.simplifiedString("try_different_date"))
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.top, 100)
    }
    
    // MARK: - Helper Functions
    private func loadEventsForSelectedDate() {
        isLoading = true
        
        // Simulate API call delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            // Mock data based on the image
            self.events = self.generateMockEvents(for: self.selectedDate)
            self.isLoading = false
        }
    }
    
    private func generateMockEvents(for date: Date) -> [EventData] {
        // Mock data matching the image
        return [
            EventData(
                region: "NSW - BLACKTOWN / SEVEN HILLS",
                venue: "HOTEL SEVEN HILLS",
                startTime: "7:30 PM",
                entry: "$25.00",
                regoTime: "6:30 PM",
                lateRegoTime: "9:35 PM",
                guarantee: "$500.00",
                pokerType: "Texas hold 'em"
            ),
            EventData(
                region: "NSW - FAR NORTH COAST",
                venue: "BANGALOW HOTEL",
                startTime: "6:30 PM",
                entry: "$20.00",
                regoTime: "5:30 PM",
                lateRegoTime: "8:35 PM",
                guarantee: "$400.00",
                pokerType: "Texas hold 'em"
            ),
            EventData(
                region: "NSW - HAWKESBURY",
                venue: "WINDSOR RSL",
                startTime: "7:00 PM",
                entry: "$65.00",
                regoTime: "6:00 PM",
                lateRegoTime: "9:05 PM",
                guarantee: "$800.00",
                pokerType: "Texas hold 'em"
            ),
            EventData(
                region: "NSW - MID NORTH COAST",
                venue: "KEMPSEY MACLEAY RSL",
                startTime: "6:30 PM",
                entry: "$10.00",
                regoTime: "5:30 PM",
                lateRegoTime: "8:35 PM",
                guarantee: "$200.00",
                pokerType: "Texas hold 'em"
            ),
            EventData(
                region: "NSW - NORTHERN TABLELANDS",
                venue: "THE GRAND HOTEL ARMIDALE",
                startTime: "6:00 PM",
                entry: "FREE",
                regoTime: "5:00 PM",
                lateRegoTime: "8:05 PM",
                guarantee: "$300.00",
                pokerType: "Texas hold 'em"
            )
        ]
    }
}

// MARK: - Supporting Views and Models

struct EventTableRow: View {
    let event: EventData
    let rowIndex: Int
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 0) {
                Text(event.region)
                    .font(.caption)
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 12)
                
                Text(event.venue)
                    .font(.caption)
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 12)
                
                Text(event.startTime)
                    .font(.caption)
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 12)
                
                Text(event.entry)
                    .font(.caption)
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 12)
            }
            .background(Color.white)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct EventDetailPopup: View {
    let event: EventData
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text(languageManager.simplifiedString("details"))
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                
                Spacer()
                
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .foregroundColor(.gray)
                        .font(.title3)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 16)
            
            // Event Information
            HStack(spacing: 20) {
                // Left Column
                VStack(spacing: 16) {
                    DetailRow(
                        icon: "dollarsign.circle.fill",
                        label: languageManager.simplifiedString("entry_fee"),
                        value: event.entry
                    )
                    
                    DetailRow(
                        icon: "clock.fill",
                        label: languageManager.simplifiedString("start_time"),
                        value: event.startTime
                    )
                    
                    DetailRow(
                        icon: "banknote.fill",
                        label: languageManager.simplifiedString("guarantee"),
                        value: event.guarantee
                    )
                }
                
                // Right Column
                VStack(spacing: 16) {
                    DetailRow(
                        icon: "clock.fill",
                        label: languageManager.simplifiedString("rego_time"),
                        value: event.regoTime
                    )
                    
                    DetailRow(
                        icon: "clock.fill",
                        label: languageManager.simplifiedString("late_rego_time"),
                        value: event.lateRegoTime
                    )
                    
                    DetailRow(
                        icon: "circle.fill",
                        label: languageManager.simplifiedString("poker_type"),
                        value: event.pokerType
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
            
            // Action Buttons
            HStack(spacing: 12) {
                
                Button(languageManager.simplifiedString("close")) {
                    dismiss()
                }
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Color.gray)
                .cornerRadius(8)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
        .background(Color.white)
        .cornerRadius(12)
        .padding(.horizontal, 20)
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
    }
}

struct DetailRow: View {
    let icon: String
    let label: String
    let value: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.green)
                .font(.caption)
                .frame(width: 16)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                
                Text(value)
                    .font(.caption2)
                    .foregroundColor(.black)
            }
            
            Spacer()
        }
    }
}

struct FilterButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(isSelected ? .white : .green)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.green : Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color.green, lineWidth: 1)
                )
                .cornerRadius(4)
        }
    }
}

struct EventData: Identifiable {
    let id = UUID()
    let region: String
    let venue: String
    let startTime: String
    let entry: String
    let regoTime: String
    let lateRegoTime: String
    let guarantee: String
    let pokerType: String
}

// MARK: - Date Button
struct DateButton: View {
    let dayName: String
    let dayNumber: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(dayName)
                    .font(.caption)
                    .foregroundColor(isSelected ? .white : .gray)
                Text(dayNumber)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(isSelected ? .white : .black)
            }
            .frame(width: 50, height: 60)
            .background(isSelected ? Color.green : Color.white)
            .cornerRadius(8)
            .shadow(radius: 2)
        }
    }
}

#Preview {
    EventView()
} 
