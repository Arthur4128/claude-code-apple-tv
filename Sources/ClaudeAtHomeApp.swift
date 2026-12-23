import SwiftUI

@main
struct ClaudeAtHomeApp: App {
    @StateObject private var conversation = Conversation()

    var body: some Scene {
        WindowGroup {
            ConversationView()
                .environmentObject(conversation)
        }
    }
}
