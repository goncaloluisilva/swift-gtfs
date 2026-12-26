public struct StopTime: Codable, FromCSVLine {
    public let tripId: String
    public let arrivalTime: String?
    public let departureTime: String?
    public let stopId: String
    public let stopSequence: Int
    public let stopHeadsign: String?
    public let pickupType: PickupType?
    public let dropOffType: DropOffType?
    public let shapeDistTraveled: Float?
    public let timepoint: Timepoint?

    public init(line: CSVLine) {
        tripId = line["trip_id"]!
        arrivalTime = line["arrival_time"]
        departureTime = line["departure_time"]
        stopId = line["stop_id"]!
        stopSequence = Int(line["stop_sequence"]!)!
        stopHeadsign = line["stop_headsign"]
        pickupType = PickupType.from(line["pickup_type"])
        dropOffType = DropOffType.from(line["drop_off_type"])
        shapeDistTraveled = Float.from(line["shape_dist_traveled"])
        timepoint = Timepoint.from(line["timepoint"])
    }
}
