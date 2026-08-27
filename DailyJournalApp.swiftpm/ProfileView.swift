import SwiftUI

struct ProfileView: View {
    
    @AppStorage("userName") private var userName: String?
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    var body: some View {
        VStack(spacing: 25) {
            
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 150, height: 150)
            
            Text(userName ?? "")
                .font(.title2)
                .bold()
            
            Toggle("Dark Mode", isOn: $isDarkMode)
            
            Button("Logout") {
                userName = nil
            }
            .foregroundColor(.red)
            
            Spacer()
        }
        .padding()
        .background(AppTheme.background(isDark: isDarkMode).ignoresSafeArea())
        .navigationTitle("Profile")
    }
}
