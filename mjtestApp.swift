import SwiftUI

@main
struct mjtestApp: App {
    @StateObject var viewModel = AuthViewModel()
    @StateObject var languageManager = LanguageManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
                .environmentObject(languageManager)
        }
    }
}
