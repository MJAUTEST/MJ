import SwiftUI

struct Notification: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let message: String
    let date: Date
    let type: NotificationType
    
    enum NotificationType {
        case tournament
        case game
        case ranking
        case offer
        case security
        case update
        case summary
        case venue
        
        var icon: String {
            switch self {
            case .tournament: return "trophy"
            case .game: return "gamecontroller"
            case .ranking: return "star"
            case .offer: return "gift"
            case .security: return "shield"
            case .update: return "arrow.down.circle"
            case .summary: return "chart.bar"
            case .venue: return "building.2"
            }
        }
        
        var color: Color {
            switch self {
            case .tournament: return .orange
            case .game: return .blue
            case .ranking: return .yellow
            case .offer: return .green
            case .security: return .red
            case .update: return .purple
            case .summary: return .cyan
            case .venue: return .brown
            }
        }
    }
}

struct NotificationView: View {
    @State private var notifications: [Notification] = []
    @State private var selected: Set<UUID> = []
    @State private var pushNotificationsEnabled = false
    @State private var emailNotificationsEnabled = false
    @State private var smsNotificationsEnabled = false
    @EnvironmentObject var languageManager: LanguageManager
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Top bar
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.title2)
                            .foregroundColor(.black)
                    }
                    Spacer()
                    Text(languageManager.simplifiedString("notifications"))
                        .font(.title3)
                        .foregroundColor(.black)
                    Spacer()
                    // Invisible for alignment
                    Image(systemName: "chevron.left")
                        .opacity(0)
                }
                .padding(.horizontal)
                .padding(.top, 16)
                .padding(.bottom, 8)
                Divider()

                if notifications.isEmpty {
                    Spacer()
                    VStack(spacing: 24) {
                        // Logo (replace with your asset if available)
                        Image(systemName: "star")
                            .resizable()
                            .frame(width: 80, height: 80)
                            .foregroundColor(.black)
                            .padding(.bottom, 8)
                        Text(languageManager.simplifiedString("you_currently_have_no_notifications"))
                            .font(.headline)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black)
                    }
                    Spacer()
                } else {
                    VStack(spacing: 0) {
                        // Delete button (only show when items are selected)
                        if !selected.isEmpty {
                            HStack {
                                Button(action: deleteSelected) {
                                    HStack {
                                        Image(systemName: "trash")
                                        Text("\(languageManager.simplifiedString("delete_selected")) (\(selected.count))")
                                    }
                                    .foregroundColor(.red)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(Color.red.opacity(0.1))
                                    .cornerRadius(8)
                                }
                                Spacer()
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 8)
                            .background(Color(.systemGray6))
                        }
                        
                        List(selection: $selected) {
                            ForEach(notifications) { notification in
                                NotificationRow(notification: notification, isSelected: selected.contains(notification.id))
                                    .contentShape(Rectangle())
                                    .onTapGesture {
                                        toggleSelection(for: notification)
                                    }
                            }
                        }
                        .listStyle(InsetGroupedListStyle())
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .onAppear {
            loadFakeNotifications()
        }
        .onChange(of: languageManager.currentLanguage) { _, _ in
            loadFakeNotifications()
        }
    }
    
    private func loadFakeNotifications() {
        notifications = generateFakeNotifications()
    }
    
    private func generateFakeNotifications() -> [Notification] {
        let calendar = Calendar.current
        let now = Date()
        
        return [
            Notification(
                title: languageManager.simplifiedString("new_tournament_available"),
                message: languageManager.simplifiedString("sydney_championships_message"),
                date: calendar.date(byAdding: .hour, value: -2, to: now) ?? now,
                type: .tournament
            ),
            Notification(
                title: languageManager.simplifiedString("game_reminder"),
                message: languageManager.simplifiedString("game_reminder_message"),
                date: calendar.date(byAdding: .hour, value: -5, to: now) ?? now,
                type: .game
            ),
            Notification(
                title: languageManager.simplifiedString("ranking_update"),
                message: languageManager.simplifiedString("ranking_update_message"),
                date: calendar.date(byAdding: .day, value: -1, to: now) ?? now,
                type: .ranking
            ),
            Notification(
                title: languageManager.simplifiedString("special_offer"),
                message: languageManager.simplifiedString("special_offer_message"),
                date: calendar.date(byAdding: .day, value: -2, to: now) ?? now,
                type: .offer
            ),
            Notification(
                title: languageManager.simplifiedString("weekly_summary"),
                message: languageManager.simplifiedString("weekly_summary_message"),
                date: calendar.date(byAdding: .day, value: -4, to: now) ?? now,
                type: .summary
            )
        ]
    }
    
    private func toggleSelection(for notification: Notification) {
        if selected.contains(notification.id) {
            selected.remove(notification.id)
        } else {
            selected.insert(notification.id)
        }
    }
    
    private func deleteSelected() {
        notifications.removeAll { selected.contains($0.id) }
        selected.removeAll()
    }
}

struct NotificationRow: View {
    let notification: Notification
    let isSelected: Bool
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Notification type icon
            Image(systemName: notification.type.icon)
                .font(.title2)
                .foregroundColor(notification.type.color)
                .frame(width: 30, height: 30)
                .background(notification.type.color.opacity(0.1))
                .cornerRadius(15)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(notification.title)
                    .font(.headline)
                    .fontWeight(.semibold)
                Text(notification.message)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .lineLimit(2)
                Text(notification.date, style: .relative)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            VStack {
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.blue)
                        .font(.title3)
                } else {
                    // Unread indicator (simple dot)
                    Circle()
                        .fill(notification.type.color)
                        .frame(width: 8, height: 8)
                }
                Spacer()
            }
        }
        .padding(.vertical, 8)
        .background(isSelected ? Color.blue.opacity(0.05) : Color.clear)
        .cornerRadius(8)
    }
} 

struct NotificationView_Previews: PreviewProvider {
    static var previews: some View {
        NotificationView()
            .environmentObject(LanguageManager())
    }
}
