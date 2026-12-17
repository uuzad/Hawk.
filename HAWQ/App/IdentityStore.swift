import Foundation
import Combine

@MainActor
final class IdentityStore: ObservableObject {
    @Published private(set) var localID: String

    private let defaultsKey = "hawq.local.identity.v1"

    init() {
        if let savedID = UserDefaults.standard.string(forKey: defaultsKey),
           UUID(uuidString: savedID) != nil {
            localID = savedID
        } else {
            let newID = UUID().uuidString.lowercased()
            UserDefaults.standard.set(newID, forKey: defaultsKey)
            localID = newID
        }
    }
}
