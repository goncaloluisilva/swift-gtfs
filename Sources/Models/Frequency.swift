public struct Frequency: Codable, FromCSVLine {
    public let tripId: String
    public let startTime: String
    public let endTime: String
    public let headwaySecs: Int
    public let exactTimes: ExactTimes?

    public init(line: CSVLine) {
        tripId = line["trip_id"]!
        startTime = line["start_time"]!
        endTime = line["end_time"]!
        headwaySecs = Int.from(line["headway_secs"])!
        exactTimes = ExactTimes.from(line["exact_times"])
    }
}
