public enum Direction: Int, Codable, Sendable {
    case travelInOneDirection = 0
    case travelInOppositeDirection = 1

    static func from(_ string: String?) -> Direction? {
        if let string = string {
            if let int = Int(string) {
                return Direction(rawValue: int) ?? .travelInOneDirection

            } else {
                return .travelInOneDirection
            }

        } else {
            return nil
        }
    }
}
