import SwiftUI

struct ChannelsView: View {
    let language: HAWQLanguage

    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: "dot.radiowaves.left.and.right")
                .font(.system(size: 38, weight: .light))
                .foregroundStyle(.secondary)
            Text(language.text("Каналов пока нет", "No channels yet"))
                .font(.title3.weight(.semibold))
            Text(language.text(
                "Локальное обнаружение каналов будет добавлено следующим этапом.",
                "Nearby channel discovery will be added in a later stage."
            ))
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .frame(maxWidth: 280)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .navigationTitle(language.text("Каналы", "Channels"))
    }
}
