import Foundation

/// Talks to the server in this repository, which runs Claude Code on your computer.
struct HomeServer {
    struct Reply: Decodable {
        let answer: String
        let history: String
        let done: String
    }

    private struct Question: Encodable {
        let question: String
        let history: String
    }

    struct SetupError: LocalizedError {
        var errorDescription: String? {
            "The server address does not look right. It should look like http://192.168.1.20:8787"
        }
    }

    let address: String
    let token: String

    /// Returns the reply and whether the server accepted the question.
    func ask(_ question: String, history: String) async throws -> (reply: Reply, accepted: Bool) {
        var base = address.trimmingCharacters(in: .whitespacesAndNewlines)
        while base.hasSuffix("/") { base.removeLast() }
        guard let url = URL(string: base + "/ask"), url.host != nil,
              let scheme = url.scheme?.lowercased(), ["https", "http"].contains(scheme)
        else { throw SetupError() }

        var request = URLRequest(url: url, timeoutInterval: 30)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.httpBody = try JSONEncoder().encode(Question(question: question, history: history))

        let (data, response) = try await URLSession.shared.data(for: request)
        let reply = try JSONDecoder().decode(Reply.self, from: data)
        return (reply, (response as? HTTPURLResponse)?.statusCode == 200)
    }
}
