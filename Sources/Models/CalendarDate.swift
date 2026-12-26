public struct CalendarDate: Codable, FromCSVLine {
    public let serviceId: String
    public let date: String
    public let exceptionType: ExceptionType

    public init(line: CSVLine) {
        serviceId = line["service_id"]!
        date = line["date"]!
        exceptionType = ExceptionType.from(line["exception_type"]!)
    }
}
