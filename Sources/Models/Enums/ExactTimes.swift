public enum ExactTimes: Int, Codable, Sendable {
    case frequencyBasedTrips = 0
    case scheduleBasedTrips = 1

    static func from(_ string: String?) -> ExactTimes? {
        if let string = string {
            if let int = Int(string) {
                return ExactTimes(rawValue: int) ?? .frequencyBasedTrips

            } else {
                return .frequencyBasedTrips
            }

        } else {
            return .frequencyBasedTrips
        }
    }
}
