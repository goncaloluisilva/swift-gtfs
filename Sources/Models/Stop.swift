public struct Stop: Codable, FromCSVLine {
    public let stopId: String
    public let stopCode: String?
    public let stopName: String?
    public let stopDesc: String?
    public let stopLat: Double?
    public let stopLon: Double?
    public let zoneId: String?
    public let stopUrl: String?
    public let locationType: LocationType?
    public let parentStation: String?
    public let stopTimezone: String?
    public let wheelchairBoarding: WheelchairAccessible?
    public let levelId: String?
    public let platformCode: String?

    public init(line: CSVLine) {
        stopId = line["stop_id"]!
        stopCode = line["stop_code"]
        stopName = line["stop_name"]
        stopDesc = line["stop_desc"]
        stopLat = Double.from(line["stop_lat"])
        stopLon = Double.from(line["stop_lon"])
        zoneId = line["zone_id"]
        stopUrl = line["stop_url"]
        locationType = LocationType.from(line["location_type"])
        parentStation = line["parent_station"]
        stopTimezone = line["stop_timezone"]
        wheelchairBoarding = WheelchairAccessible.from(line["wheelchair_boarding"])
        levelId = line["level_id"]
        platformCode = line["platform_code"]
    }
}
