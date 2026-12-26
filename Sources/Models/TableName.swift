public enum TableName: String, Codable {
    case agency
    case stops
    case routes
    case trips
    case stopTimes = "stop_times"
    case feedInfo = "feed_info"

    static func from(_ string: String) -> TableName {
        TableName(rawValue: string) ?? .agency
    }
}
