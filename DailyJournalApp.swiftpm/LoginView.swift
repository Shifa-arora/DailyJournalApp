import SwiftUI

struct LoginView: View {
    
    @State private var name = ""
    @AppStorage("userName") private var userName: String?
    
    var body: some View {
        VStack(spacing: 30) {
            
            Text("Welcome 👋")
                .font(.largeTitle)
                .bold()
            
            TextField("Enter Your Name", text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, 40)
            
            Button("Continue") {
                if !name.isEmpty {
                    userName = name
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(12)
            .padding(.horizontal, 40)
        }
    }
}
