public struct GTFSCalendar: Codable, FromCSVLine {
    public let serviceId: String
    public let monday: ServiceAvailable
    public let tuesday: ServiceAvailable
    public let wednesday: ServiceAvailable
    public let thursday: ServiceAvailable
    public let friday: ServiceAvailable
    public let saturday: ServiceAvailable
    public let sunday: ServiceAvailable
    public let startDate: String
    public let endDate: String

    public init(line: CSVLine) {
        serviceId = line["service_id"]!
        monday = ServiceAvailable.from(line["monday"]!)
        tuesday = ServiceAvailable.from(line["tuesday"]!)
        wednesday = ServiceAvailable.from(line["wednesday"]!)
        thursday = ServiceAvailable.from(line["thursday"]!)
        friday = ServiceAvailable.from(line["friday"]!)
        saturday = ServiceAvailable.from(line["saturday"]!)
        sunday = ServiceAvailable.from(line["sunday"]!)
        startDate = line["start_date"]!
        endDate = line["end_date"]!
    }
}
