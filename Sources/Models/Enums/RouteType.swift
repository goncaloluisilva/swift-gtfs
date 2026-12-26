public enum RouteType: Int, Codable, Sendable {
    case tramStreetcaseOrLightRail = 0
    case subwayOrMetro = 1
    case rail = 2
    case bus = 3
    case ferry = 4
    case cableCar = 5
    case gondolaOrSuspendedCableCar = 6
    case funicular = 7

    static func from(_ string: String?) -> RouteType? {
        if let string = string {
            if let int = Int(string) {
                return RouteType(rawValue: int) ?? .tramStreetcaseOrLightRail

            } else {
                return .tramStreetcaseOrLightRail
            }

        } else {
            return nil
        }
    }
}
