import SwiftUI

struct FeedbackView: View {
    
    @AppStorage("userName") private var userName: String?
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    @State private var feedback = ""
    @State private var allFeedback: [String] = []
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                Text("Give Feedback")
                    .font(.title2)
                    .bold()
                
                TextEditor(text: $feedback)
                    .frame(height: 100)
                    .padding()
                    .background(AppTheme.card(isDark: isDarkMode))
                    .cornerRadius(12)
                
                Button("Submit") {
                    saveFeedback()
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(12)
                
                ForEach(allFeedback, id: \.self) { item in
                    Text(item)
                        .padding()
                        .background(AppTheme.card(isDark: isDarkMode))
                        .cornerRadius(12)
                }
            }
            .padding()
        }
        .background(AppTheme.background(isDark: isDarkMode).ignoresSafeArea())
        .navigationTitle("Feedback")
        .onAppear {
            loadFeedback()
        }
    }
    
    func saveFeedback() {
        guard let user = userName, !feedback.isEmpty else { return }
        
        allFeedback.insert(feedback, at: 0)
        feedback = ""
        
        UserDefaults.standard.set(allFeedback,
                                  forKey: "feedback_\(user)")
    }
    
    func loadFeedback() {
        guard let user = userName else { return }
        allFeedback = UserDefaults.standard.stringArray(forKey: "feedback_\(user)") ?? []
    }
}
