public enum ServiceAvailable: Int, Codable {
    case notAvailableForAll = 0
    case availableForAll = 1

    static func from(_ string: String) -> ServiceAvailable {
        if let int = Int(string) {
            return ServiceAvailable(rawValue: int) ?? .notAvailableForAll

        } else {
            return .notAvailableForAll
        }
    }
}
