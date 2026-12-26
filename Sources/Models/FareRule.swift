public struct FareRule: Codable, FromCSVLine {
    public let fareId: String
    public let routeId: String?
    public let originId: String?
    public let destinationId: String?
    public let containsId: String?

    public init(line: CSVLine) {
        fareId = line["fare_id"]!
        routeId = line["route_id"]
        originId = line["origin_id"]
        destinationId = line["destination_id"]
        containsId = line["contains_id"]
    }
}
