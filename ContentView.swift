import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: ChatStore
    @State private var draft = ""

    var body: some View {
        NavigationView {
            sidebar
            chatPanel
        }
        .navigationViewStyle(.columns)
        .tint(Color(red: 0.20, green: 0.55, blue: 0.48))
    }

    private var sidebar: some View {
        VStack(spacing: 0) {
            HStack {
                Text("My ChatGPT")
                    .font(.title2.bold())
                Spacer()
                Button(action: store.newConversation) {
                    Image(systemName: "square.and.pencil")
                        .font(.title3)
                }
                .accessibilityLabel("新建对话")
            }
            .padding()

            List {
                Section("聊天记录") {
                    ForEach(store.conversations) { conversation in
                        Button {
                            store.selectedConversationID = conversation.id
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: "bubble.left")
                                    .foregroundColor(.secondary)
                                Text(conversation.title)
                                    .lineLimit(1)
                                Spacer(minLength: 0)
                                if conversation.id == store.selectedConversationID {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.accentColor)
                                }
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .contextMenu {
                            Button(role: .destructive) {
                                store.deleteConversation(conversation.id)
                            } label: {
                                Label("删除对话", systemImage: "trash")
                            }
                        }
                    }
                }
            }
            .listStyle(.sidebar)

            VStack(alignment: .leading, spacing: 5) {
                Label("本地体验版", systemImage: "iphone")
                    .font(.caption.weight(.semibold))
                Text("聊天内容保存在这台 iPad 上")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .frame(minWidth: 250)
    }

    private var chatPanel: some View {
        VStack(spacing: 0) {
            HStack {
                Text(store.selectedConversation?.title ?? "My ChatGPT")
                    .font(.headline)
                Spacer()
                Image(systemName: "ellipsis")
                    .foregroundColor(.secondary)
            }
            .padding()
            Divider()

            if let conversation = store.selectedConversation {
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 18) {
                            ForEach(conversation.messages) { message in
                                MessageBubble(message: message)
                                    .id(message.id)
                            }
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 24)
                    }
                    .onChange(of: conversation.messages.count) { _ in
                        if let last = conversation.messages.last {
                            withAnimation {
                                proxy.scrollTo(last.id, anchor: .bottom)
                            }
                        }
                    }
                }
            } else {
                Spacer()
                Text("新建一个对话，开始记录想法。")
                    .foregroundColor(.secondary)
                Spacer()
            }

            VStack(spacing: 8) {
                HStack(alignment: .bottom, spacing: 10) {
                    TextField("发送消息（本地记录）", text: $draft, axis: .vertical)
                        .lineLimit(1...5)
                        .textFieldStyle(.plain)
                        .padding(12)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 18))

                    Button(action: send) {
                        Image(systemName: "arrow.up")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(width: 42, height: 42)
                            .background(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? Color.gray : Color.accentColor)
                            .clipShape(Circle())
                    }
                    .disabled(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .accessibilityLabel("发送")
                }
                Text("当前版本不会连接 AI 服务，也不会产生 API 费用。")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .padding()
        }
        .frame(minWidth: 420)
        .navigationBarHidden(true)
    }

    private func send() {
        store.send(draft)
        draft = ""
    }
}

private struct MessageBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.role == .user { Spacer(minLength: 50) }

            Text(message.text)
                .font(.body)
                .foregroundColor(message.role == .user ? .white : .primary)
                .padding(14)
                .background(message.role == .user ? Color.accentColor : Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 18))

            if message.role == .assistant { Spacer(minLength: 50) }
        }
        .frame(maxWidth: .infinity)
    }
}
