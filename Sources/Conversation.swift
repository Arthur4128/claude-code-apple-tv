import AVFoundation
import SwiftUI

@MainActor
final class Conversation: ObservableObject {
    @Published private(set) var question = ""
    @Published private(set) var answer = "What would you like to know?"
    @Published private(set) var isThinking = false
    @Published private(set) var isConnected = false

    private var history = ""
    private var task: Task<Void, Never>?
    private let voice = AVSpeechSynthesizer()

    init() { refreshConnection() }

    func refreshConnection() {
        isConnected = !HomeSettings.address.isEmpty && !HomeSettings.token.isEmpty
    }

    func ask(_ text: String) {
        let words = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !words.isEmpty, !isThinking else { return }
        voice.stopSpeaking(at: .immediate)
        question = words
        answer = "Thinking…"
        isThinking = true

        let server = HomeServer(address: HomeSettings.address, token: HomeSettings.token)
        let earlier = history
        task = Task {
            let result: String
            do {
                let (reply, accepted) = try await server.ask(words, history: earlier)
                guard !Task.isCancelled else { return }
                result = reply.answer
                if accepted { history = reply.history }
            } catch let error as HomeServer.SetupError {
                result = error.localizedDescription
            } catch is DecodingError {
                result = "The server sent an answer I could not read. Please check its address."
            } catch {
                result = "I could not reach your server. Please check the connection."
            }
            guard !Task.isCancelled else { return }
            isThinking = false
            answer = result
            voice.speak(AVSpeechUtterance(string: result))
        }
    }

    func startOver() {
        task?.cancel()
        voice.stopSpeaking(at: .immediate)
        history = ""
        question = ""
        answer = "What would you like to know?"
        isThinking = false
    }
}
