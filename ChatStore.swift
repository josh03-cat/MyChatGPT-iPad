import Foundation
import Combine

@MainActor
final class ChatStore: ObservableObject {
    @Published var conversations: [ChatConversation] = []
    @Published var selectedConversationID: UUID?

    private let storageKey = "MyChatGPT.conversations.v1"

    init() {
        load()
        if conversations.isEmpty {
            let first = ChatConversation()
            conversations = [first]
            selectedConversationID = first.id
            save()
        } else {
            selectedConversationID = conversations.first?.id
        }
    }

    var selectedConversation: ChatConversation? {
        conversations.first { $0.id == selectedConversationID }
    }

    func newConversation() {
        let conversation = ChatConversation()
        conversations.insert(conversation, at: 0)
        selectedConversationID = conversation.id
        save()
    }

    func send(_ text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, let id = selectedConversationID,
              let index = conversations.firstIndex(where: { $0.id == id }) else { return }

        conversations[index].messages.append(ChatMessage(role: .user, text: trimmed))
        if conversations[index].title == "新对话" {
            conversations[index].title = String(trimmed.prefix(22))
        }
        conversations[index].updatedAt = Date()
        save()
    }

    func deleteConversation(_ id: UUID) {
        conversations.removeAll { $0.id == id }
        if selectedConversationID == id {
            selectedConversationID = conversations.first?.id
        }
        if conversations.isEmpty {
            newConversation()
        }
        save()
    }

    private func save() {
        do {
            let data = try JSONEncoder().encode(conversations)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("保存聊天记录失败：\(error)")
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            conversations = try JSONDecoder().decode([ChatConversation].self, from: data)
        } catch {
            conversations = []
        }
    }
}
