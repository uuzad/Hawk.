import SwiftUI

struct ChatsView: View {
    let language: HAWQLanguage

    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: "bubble.left.and.bubble.right")
                .font(.system(size: 38, weight: .light))
                .foregroundStyle(.secondary)
            Text(language.text("Пока нет чатов", "No chats yet"))
                .font(.title3.weight(.semibold))
            Text(language.text(
                "Когда рядом появятся другие устройства HAWQ., здесь можно будет начать переписку.",
                "When other HAWQ. devices are discovered nearby, you will be able to start a conversation here."
            ))
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .frame(maxWidth: 280)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .navigationTitle("HAWQ.")
    }
}
