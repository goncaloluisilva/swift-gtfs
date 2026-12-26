public enum DropOffType: Int, Codable, Sendable {
    case regularlyScheduled = 0
    case noDropOffAvailable = 1
    case phoneAgencyForDropOff = 2
    case coordinateWithDriver = 3

    static func from(_ string: String?) -> DropOffType? {
        if let string = string {
            if let int = Int(string) {
                return DropOffType(rawValue: int) ?? .regularlyScheduled

            } else {
                return .regularlyScheduled
            }

        } else {
            return nil
        }
    }
}
