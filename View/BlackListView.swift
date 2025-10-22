import SwiftUI

struct BlackListView: View {
    @State private var blackList: [String] = []
    @State private var newNumber: String = ""
    @FocusState private var isTextFieldFocused: Bool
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
                    Text("Blacklist")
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
                Spacer()
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        TextField("Enter user number", text: $newNumber)
                            .keyboardType(.numberPad)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .focused($isTextFieldFocused)
                        Button(action: addNumber) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                                .foregroundColor(.blue)
                        }
                        .disabled(newNumber.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                    .padding(.horizontal)
                    
                    if blackList.isEmpty {
                        Spacer()
                        Text("No users in blacklist.")
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity, alignment: .center)
                        Spacer()
                    } else {
                        List {
                            ForEach(blackList, id: \.self) { number in
                                HStack {
                                    Text(number)
                                    Spacer()
                                    Button(action: { removeNumber(number) }) {
                                        Image(systemName: "trash")
                                            .foregroundColor(.red)
                                    }
                                }
                            }
                            .onDelete(perform: delete)
                        }
                    }
                }
            }
        }
    }
    
    private func addNumber() {
        let trimmed = newNumber.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty, !blackList.contains(trimmed) else { return }
        blackList.append(trimmed)
        newNumber = ""
        isTextFieldFocused = false
    }
    
    private func removeNumber(_ number: String) {
        blackList.removeAll { $0 == number }
    }
    
    private func delete(at offsets: IndexSet) {
        blackList.remove(atOffsets: offsets)
    }
}

struct BlackListView_Previews: PreviewProvider {
    static var previews: some View {
        BlackListView()
    }
} 
