public enum Timepoint: Int, Codable, Sendable {
    case approximate = 0
    case exact = 1

    static func from(_ string: String?) -> Timepoint? {
        if let string = string {
            if let int = Int(string) {
                return Timepoint(rawValue: int) ?? .exact

            } else {
                return .exact
            }
        } else {
            return nil
        }
    }
}
