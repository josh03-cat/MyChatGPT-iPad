import Foundation

struct ChatMessage: Identifiable, Codable {
    enum Role: String, Codable {
        case user
        case assistant
    }

    let id: UUID
    let role: Role
    let text: String
    let createdAt: Date

    init(role: Role, text: String) {
        self.id = UUID()
        self.role = role
        self.text = text
        self.createdAt = Date()
    }
}

struct ChatConversation: Identifiable, Codable {
    let id: UUID
    var title: String
    var messages: [ChatMessage]
    var updatedAt: Date

    init(title: String = "新对话") {
        self.id = UUID()
        self.title = title
        self.messages = [
            ChatMessage(role: .assistant, text: "你好！我是 My ChatGPT。当前版本为本地体验版，可以记录你输入的内容。连接 AI 服务的功能尚未启用。")
        ]
        self.updatedAt = Date()
    }
}
