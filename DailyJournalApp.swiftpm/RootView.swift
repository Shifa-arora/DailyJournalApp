import SwiftUI

struct RootView: View {
    
    @AppStorage("userName") private var userName: String?
    
    var body: some View {
        if userName == nil {
            LoginView()
        } else {
            NavigationStack {
                ContentView()
            }
        }
    }
}
