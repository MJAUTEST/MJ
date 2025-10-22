import SwiftUI

struct FamilyMemberView: View {
    @State private var familyMembers: [String] = []
    @State private var newAccountNumber: String = ""
    @FocusState private var isTextFieldFocused: Bool
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.title2)
                            .foregroundColor(.black)
                    }
                    Spacer()
                    Text("Family Member")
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
                        TextField("Enter account number", text: $newAccountNumber)
                            .keyboardType(.numberPad)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .focused($isTextFieldFocused)
                        Button(action: addMember) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                                .foregroundColor(.blue)
                        }
                        .disabled(newAccountNumber.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                    .padding(.horizontal)
                    
                    if familyMembers.isEmpty {
                        Spacer()
                        Text("No family members added.")
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity, alignment: .center)
                        Spacer()
                    } else {
                        List {
                            ForEach(familyMembers, id: \.self) { number in
                                HStack {
                                    Text(number)
                                    Spacer()
                                    Button(action: { removeMember(number) }) {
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
    
    private func addMember() {
        let trimmed = newAccountNumber.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty, !familyMembers.contains(trimmed) else { return }
        familyMembers.append(trimmed)
        newAccountNumber = ""
        isTextFieldFocused = false
    }
    
    private func removeMember(_ number: String) {
        familyMembers.removeAll { $0 == number }
    }
    
    private func delete(at offsets: IndexSet) {
        familyMembers.remove(atOffsets: offsets)
    }
}

struct FamilyMemberView_Previews: PreviewProvider {
    static var previews: some View {
        FamilyMemberView()
    }
} 
