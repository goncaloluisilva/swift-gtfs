public struct Pathway: Codable, FromCSVLine {
    public let pathwayId: String
    public let fromStopId: String
    public let toStopId: String
    public let pathwayMode: PathwayMode
    public let isBidirectional: Bidirectional
    public let length: Float?
    public let transversalTime: Int?
    public let stairCount: Int?
    public let maxSlope: Float?
    public let minWidth: Float?
    public let signpostedAs: String?
    public let reversedSignpostedAs: String?

    public init(line: CSVLine) {
        pathwayId = line["pathway_id"]!
        fromStopId = line["from_stop_id"]!
        toStopId = line["to_stop_id"]!
        pathwayMode = PathwayMode.from(line["pathway_mode"]!)
        isBidirectional = Bidirectional.from(line["is_bidirectional"]!)
        length = Float.from(line["length"])
        transversalTime = Int.from(line["transversal_time"])
        stairCount = Int.from(line["stair_count"])
        maxSlope = Float.from(line["max_slope"])
        minWidth = Float.from(line["min_width"])
        signpostedAs = line["signposted_as"]
        reversedSignpostedAs = line["reversed_signposted_as"]
    }
}
