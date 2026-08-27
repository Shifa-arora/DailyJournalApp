import SwiftUI

struct AppTheme {
    
    static func background(isDark: Bool) -> Color {
        return isDark
        ? Color(red: 0.36, green: 0.27, blue: 0.20)   // Light Brown (Dark Mode)
        : Color(red: 0.97, green: 0.95, blue: 0.92)   // Off White (Light Mode)
    }
    
    static func card(isDark: Bool) -> Color {
        return isDark
        ? Color(red: 0.45, green: 0.35, blue: 0.28)
        : Color.white
    }
}
