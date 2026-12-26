public struct Shape: Codable, FromCSVLine {
    public let shapeId: String?
    public let shapePtLat: Double
    public let shapePtLon: Double
    public let shapePtSequence: Int
    public let shapeDistTraveled: Float?

    public init(line: CSVLine) {
        shapeId = line["shape_id"]
        shapePtLat = Double.from(line["shape_pt_lat"])!
        shapePtLon = Double.from(line["shape_pt_lon"])!
        shapePtSequence = Int.from(line["shape_pt_sequence"])!
        shapeDistTraveled = Float.from(line["shape_dist_traveled"])
    }
}
