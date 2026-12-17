import SwiftUI

struct RootView: View {
    @AppStorage("hawq.language") private var languageRawValue = HAWQLanguage.system.rawValue
    @State private var selectedTab = 0

    private var language: HAWQLanguage {
        HAWQLanguage(rawValue: languageRawValue) ?? .system
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                ChatsView(language: language)
            }
            .tabItem {
                Label(language.text("Чаты", "Chats"), systemImage: "bubble.left.and.bubble.right")
            }
            .tag(0)

            NavigationStack {
                ChannelsView(language: language)
            }
            .tabItem {
                Label(language.text("Каналы", "Channels"), systemImage: "dot.radiowaves.left.and.right")
            }
            .tag(1)

            NavigationStack {
                SettingsView(language: language, languageRawValue: $languageRawValue)
            }
            .tabItem {
                Label(language.text("Настройки", "Settings"), systemImage: "gearshape")
            }
            .tag(2)
        }
        .tint(.primary)
    }
}
