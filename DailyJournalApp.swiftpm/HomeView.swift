import SwiftUI
//import FoundationModels

struct HomeView: View {
    
    @AppStorage("userName") private var userName: String?
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    @State private var selectedOption = "Write"
    @State private var entryText = ""
    @State private var entries: [JournalEntry] = []
    
    @State private var questionText = ""
    @State private var answerText = ""
    
    var body: some View {
        
        ScrollView {
            VStack(spacing: 25) {
                
                Text("🌸 How’s Your Day, \(userName ?? "")?")
                    .font(.largeTitle)
                    .bold()
                    .multilineTextAlignment(.center)
                
                Text("✨ Choose what you want to do today")
                    .foregroundColor(.gray)
                
                Picker("", selection: $selectedOption) {
                    Text("📝 Write").tag("Write")
                    Text("🤔 Ask").tag("Ask")
                }
                .pickerStyle(SegmentedPickerStyle())
                
                if selectedOption == "Write" {
                    
                    VStack(alignment: .leading, spacing: 10) {
                        
                        Text("📝 Describe Your Day")
                            .font(.title3)
                            .bold()
                        
                        TextEditor(text: $entryText)
                            .frame(height: 140)
                            .padding()
                            .background(AppTheme.card(isDark: isDarkMode))
                            .cornerRadius(15)
                        
                        Button("💾 Save Entry") {
                            saveEntry()
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            LinearGradient(colors: [.blue, .purple],
                                           startPoint: .leading,
                                           endPoint: .trailing)
                        )
                        .foregroundColor(.white)
                        .cornerRadius(15)
                    }
                    
                    ForEach(entries) { entry in
                        VStack(alignment: .leading, spacing: 6) {
                            
                            Text("📅 \(entry.date.formatted(date: .abbreviated, time: .shortened))")
                                .font(.caption)
                                .foregroundColor(.gray)
                            
                            Text(entry.text)
                                .font(.body)
                        }
                        .padding()
                        .background(AppTheme.card(isDark: isDarkMode))
                        .cornerRadius(15)
                        .shadow(radius: 3)
                    }
                    
                } else {
                    
                    VStack(alignment: .leading, spacing: 10) {
                        
                        Text("🤯 Tell Me Your Problem")
                            .font(.title3)
                            .bold()
                        
                        TextEditor(text: $questionText)
                            .frame(height: 120)
                            .padding()
                            .background(AppTheme.card(isDark: isDarkMode))
                            .cornerRadius(15)
                            .onChange(of: questionText) { _ in
                                generateAnswer()
                            }
                        
                        if !answerText.isEmpty {
                            
                            VStack(alignment: .leading, spacing: 8) {
                                
                                Text("💡 Suggested Solution")
                                    .font(.headline)
                                
                                Text(answerText)
                                    .font(.body)
                            }
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [.orange.opacity(0.7), .pink.opacity(0.6)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing)
                            )
                            .cornerRadius(15)
                            .foregroundColor(.white)
                            .shadow(radius: 5)
                        }
                    }
                }
            }
            .padding()
        }
        .background(AppTheme.background(isDark: isDarkMode).ignoresSafeArea())
        .navigationTitle("🏠 Home")
        .onAppear {
            loadEntries()
        }
    }
    
    // MARK: SAVE JOURNAL
    
    func saveEntry() {
        guard let user = userName, !entryText.isEmpty else { return }
        
        let newEntry = JournalEntry(text: entryText, date: Date())
        entries.insert(newEntry, at: 0)
        entryText = ""
        
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded,
                                      forKey: "journalEntries_\(user)")
        }
    }
    
    func loadEntries() {
        guard let user = userName else { return }
        
        if let saved = UserDefaults.standard.data(forKey: "journalEntries_\(user)"),
           let decoded = try? JSONDecoder().decode([JournalEntry].self, from: saved) {
            entries = decoded
        }
    }
    
    // MARK: SMART ANSWER SYSTEM
    
    func generateAnswer() {
        
        let text = questionText.lowercased()
        
        if text.contains("stress") || text.contains("pressure") {
            answerText = "🧘‍♂️ Slow down. Take 5 deep breaths. Break your work into small tasks. Finish one at a time. You are stronger than the pressure."
            
        } else if text.contains("sad") || text.contains("depressed") {
            answerText = "🌤 It’s okay to feel sad sometimes. Go outside, get fresh air, talk to someone you trust, and remember this phase will pass."
            
        } else if text.contains("angry") {
            answerText = "🔥 Pause before reacting. Count to 10. Drink water. Respond calmly instead of reacting emotionally."
            
        } else if text.contains("tired") {
            answerText = "😴 Your body needs rest. Drink water, reduce screen time, and sleep properly tonight."
            
        } else if text.contains("overthinking") {
            answerText = "🧠 Focus only on what you can control. Write your thoughts down and challenge negative assumptions."
            
        } else if text.isEmpty {
            answerText = ""
            
        } else {
            answerText = "✨ Every problem has a solution. Stay calm, think clearly, take small actions, and believe in yourself."
        }
    }
}
