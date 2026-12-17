import SwiftUI
import UIKit

struct SettingsView: View {
    let language: HAWQLanguage
    @Binding var languageRawValue: String
    @EnvironmentObject private var identityStore: IdentityStore
    @State private var copied = false

    var body: some View {
        Form {
            Section(language.text("Аккаунт устройства", "Device account")) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(language.text("Твой локальный ID", "Your local ID"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(identityStore.localID)
                        .font(.system(.footnote, design: .monospaced))
                        .textSelection(.enabled)
                    Button {
                        UIPasteboard.general.string = identityStore.localID
                        copied = true
                    } label: {
                        Label(
                            copied ? language.text("Скопировано", "Copied") : language.text("Копировать ID", "Copy ID"),
                            systemImage: copied ? "checkmark" : "doc.on.doc"
                        )
                    }
                }
            }

            Section(language.text("Язык", "Language")) {
                Picker(language.text("Язык приложения", "App language"), selection: $languageRawValue) {
                    ForEach(HAWQLanguage.allCases) { option in
                        Text(option.title).tag(option.rawValue)
                    }
                }
            }

            Section(language.text("Резервная копия", "Backup")) {
                Label(language.text("Export/Import появится позже", "Export/Import will be added later"), systemImage: "externaldrive")
                    .foregroundStyle(.secondary)
            }

            Section {
                HStack {
                    Text("HAWQ.")
                        .fontWeight(.semibold)
                    Spacer()
                    Text("iOS 16+")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle(language.text("Настройки", "Settings"))
    }
}
