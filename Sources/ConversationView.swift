import SwiftUI

struct ConversationView: View {
    @EnvironmentObject private var conversation: Conversation
    @State private var draft = ""
    @State private var showsSetup = false

    var body: some View {
        VStack(alignment: .leading, spacing: 32) {
            Text(conversation.question.isEmpty ? "Ask Claude Code" : conversation.question)
                .font(.headline)
                .foregroundStyle(.secondary)
                .lineLimit(2)

            ScrollView {
                Text(conversation.answer)
                    .font(.title2)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(maxHeight: .infinity)

            // Third-party apps cannot open the Siri Remote microphone. A text field
            // can: highlight it, hold the Siri button and speak.
            TextField("Hold the Siri button and ask", text: $draft)
                .disabled(conversation.isThinking)
                .onSubmit {
                    let words = draft
                    draft = ""
                    conversation.ask(words)
                }

            HStack(spacing: 32) {
                Button("New conversation") { conversation.startOver() }
                Button("Server settings") { showsSetup = true }
            }
        }
        .padding(60)
        .onAppear { showsSetup = !conversation.isConnected }
        .sheet(isPresented: $showsSetup) { SetupView() }
    }
}

struct SetupView: View {
    @EnvironmentObject private var conversation: Conversation
    @Environment(\.dismiss) private var dismiss
    @State private var address = HomeSettings.address
    @State private var token = ""
    @State private var problem = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 32) {
            Text("Connect to your server").font(.title2)
            Text("Tip: your iPhone can act as the keyboard for these fields.")
                .foregroundStyle(.secondary)
            TextField("http://192.168.1.20:8787", text: $address)
                .keyboardType(.URL)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            SecureField("Home token", text: $token)
            if !problem.isEmpty { Text(problem).foregroundStyle(.red) }
            Button("Save", action: save).disabled(address.isEmpty || token.isEmpty)
        }
        .padding(80)
    }

    private func save() {
        guard HomeSettings.saveToken(token.trimmingCharacters(in: .whitespacesAndNewlines)) else {
            problem = "The token could not be saved on this Apple TV."
            return
        }
        HomeSettings.address = address.trimmingCharacters(in: .whitespacesAndNewlines)
        conversation.startOver()
        conversation.refreshConnection()
        dismiss()
    }
}
