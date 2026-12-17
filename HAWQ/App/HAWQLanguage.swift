import Foundation

enum HAWQLanguage: String, CaseIterable, Identifiable {
    case system
    case russian
    case english

    var id: String { rawValue }

    func text(_ russian: String, _ english: String) -> String {
        switch self {
        case .russian:
            return russian
        case .english:
            return english
        case .system:
            return Locale.current.language.languageCode?.identifier == "ru" ? russian : english
        }
    }

    var title: String {
        switch self {
        case .system: return text("Как в системе", "System")
        case .russian: return "Русский"
        case .english: return "English"
        }
    }
}
