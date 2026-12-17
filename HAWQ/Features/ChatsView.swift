import SwiftUI

struct ChatsView: View {
    let language: HAWQLanguage

    var body: some View {
        ContentUnavailableView(
            language.text("Пока нет чатов", "No chats yet"),
            systemImage: "bubble.left.and.bubble.right",
            description: Text(language.text(
                "Когда рядом появятся другие устройства HAWQ., здесь можно будет начать переписку.",
                "When other HAWQ. devices are discovered nearby, you will be able to start a conversation here."
            ))
        )
        .navigationTitle("HAWQ.")
    }
}
