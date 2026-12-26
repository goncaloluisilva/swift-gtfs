public enum BikesAllowed: Int, Codable, Sendable {
    case noBikeInformation = 0
    case atleastOneBicycle = 1
    case noBicyclesAllowed = 2

    static func from(_ string: String?) -> BikesAllowed? {
        if let string = string {
            if let int = Int(string) {
                return BikesAllowed(rawValue: int) ?? .noBikeInformation

            } else {
                return .noBikeInformation
            }

        } else {
            return nil
        }
    }
}
