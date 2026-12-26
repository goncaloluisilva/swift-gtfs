public enum PathwayMode: Int, Codable, Sendable {
    case walkway = 1
    case stairs = 2
    case movingSidewalkOrTravelator = 3
    case escalator = 4
    case elevator = 5
    case fareGate = 6

    static func from(_ string: String) -> PathwayMode {
        if let int = Int(string) {
            return PathwayMode(rawValue: int) ?? .walkway

        } else {
            return .walkway
        }
    }
}
