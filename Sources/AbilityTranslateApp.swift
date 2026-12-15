import SwiftUI

@main
struct AbilityTranslateApp: App {
    var body: some Scene {
        WindowGroup {
            SiteWebView()
                .ignoresSafeArea()
                .background(Color.black)
                .preferredColorScheme(.dark)
        }
    }
}
