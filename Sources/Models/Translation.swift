public struct Translation: Codable, FromCSVLine {
    public let tableName: TableName
    public let fieldName: String
    public let language: String
    public let translation: String
    public let recordId: String?

    public init(line: CSVLine) {
        tableName = TableName.from(line["table_name"]!)
        fieldName = line["field_name"]!
        language = line["language"]!
        translation = line["translation"]!
        recordId = line["record_id"]
    }
}
