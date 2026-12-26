public enum ExceptionType: Int, Codable, Sendable {
    case serviceAdded = 1
    case serviceRemoved = 2

    static func from(_ string: String) -> ExceptionType {
        if let int = Int(string) {
            return ExceptionType(rawValue: int) ?? .serviceAdded

        } else {
            return .serviceAdded
        }
    }
}
