public struct Trip: Codable, FromCSVLine {
    public let routeId: String
    public let serviceId: String
    public let tripId: String
    public let tripHeadsign: String?
    public let tripShortName: String?
    public let directionId: Direction?
    public let blockId: String?
    public let shapeId: String?
    public let wheelchairAccessible: WheelchairAccessible?
    public let bikesAllowed: BikesAllowed?

    public init(line: CSVLine) {
        routeId = line["route_id"]!
        serviceId = line["service_id"]!
        tripId = line["trip_id"]!
        tripHeadsign = line["trip_headsign"]
        tripShortName = line["trip_short_name"]
        directionId = Direction.from(line["direction_id"])
        blockId = line["block_id"]
        shapeId = line["shape_id"]
        wheelchairAccessible = WheelchairAccessible.from(line["wheelchair_accessible"])
        bikesAllowed = BikesAllowed.from(line["bikes_allowed"])
    }
}
