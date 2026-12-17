import SwiftUI

struct ChannelsView: View {
    let language: HAWQLanguage

    var body: some View {
        ContentUnavailableView(
            language.text("Каналов пока нет", "No channels yet"),
            systemImage: "dot.radiowaves.left.and.right",
            description: Text(language.text(
                "Локальное обнаружение каналов будет добавлено следующим этапом.",
                "Nearby channel discovery will be added in a later stage."
            ))
        )
        .navigationTitle(language.text("Каналы", "Channels"))
    }
}
