public struct Level: Codable, FromCSVLine {
    public let levelId: String
    public let levelIndex: Float
    public let levelName: String?

    public init(line: CSVLine) {
        levelId = line["level_id"]!
        levelIndex = Float.from(line["level_index"])!
        levelName = line["level_name"]
    }
}
