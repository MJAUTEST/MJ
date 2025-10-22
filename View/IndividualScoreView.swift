import SwiftUI

struct IndividualScoreView: View {
    let tableNumber: Int
    let roundNumber: Int
    let players: [String]  // Expect exactly four player names
    let scores: [Int]      // Corresponding scores array of length four

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Header info
            HStack {
                Text("Table \(tableNumber)")
                    .font(.headline)
                Spacer()
                Text("Round \(roundNumber)")
                    .font(.headline)
            }

            // Player scores list
            VStack(spacing: 8) {
                ForEach(0..<min(players.count, scores.count), id: \.self) { index in
                    HStack {
                        Text(players[index])
                            .font(.subheadline)
                        Spacer()
                        Text("\(scores[index])")
                            .font(.subheadline)
                    }
                    .padding(.vertical, 4)
                    .background(index % 2 == 0 ? Color.gray.opacity(0.1) : Color.clear)
                    .cornerRadius(4)
                }
            }
            .padding(.top, 8)

            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(radius: 4)
    }
}

struct IndividualScoreView_Previews: PreviewProvider {
    static var previews: some View {
        IndividualScoreView(
            tableNumber: 5,
            roundNumber: 3,
            players: ["Alice", "Bob", "Charlie", "Dana"],
            scores: [12, 18, 9, 15]
        )
        .previewLayout(.sizeThatFits)
        .padding()
    }
}
