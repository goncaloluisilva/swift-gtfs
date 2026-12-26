public enum LocationType: Int, Codable, Sendable {
    case stop = 0
    case station = 1
    case entranceOrExit = 2
    case genericNode = 3
    case boardingArea = 4

    static func from(_ string: String?) -> LocationType? {
        if let string = string {
            if let int = Int(string) {
                return LocationType(rawValue: int) ?? .stop

            } else {
                return .stop
            }

        } else {
            return nil
        }
    }
}
