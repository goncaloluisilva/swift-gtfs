public enum Bidirectional: Int, Codable, Sendable {
    case unidirectional = 0
    case bidirectional = 1

    static func from(_ string: String) -> Bidirectional {
        if let int = Int(string) {
            return Bidirectional(rawValue: int) ?? .unidirectional

        } else {
            return .unidirectional
        }
    }
}
