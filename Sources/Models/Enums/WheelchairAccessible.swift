public enum WheelchairAccessible: Int, Codable, Sendable {
    case noInformation = 0
    case wheelchairAccessible = 1
    case notWheelchairAccessible = 2

    static func from(_ string: String?) -> WheelchairAccessible? {
        if let string = string {
            if let int = Int(string) {
                return WheelchairAccessible(rawValue: int) ?? .noInformation

            } else {
                return .noInformation
            }

        } else {
            return nil
        }
    }
}
