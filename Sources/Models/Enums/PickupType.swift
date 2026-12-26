public enum PickupType: Int, Codable, Sendable {
    case regularlyScheduled = 0
    case noPickupAvailable = 1
    case phoneAgencyForPickup = 2
    case coordinateWithDriver = 3

    static func from(_ string: String?) -> PickupType? {
        if let string = string {
            if let int = Int(string) {
                return PickupType(rawValue: int) ?? .regularlyScheduled

            } else {
                return .regularlyScheduled
            }

        } else {
            return nil
        }
    }
}
