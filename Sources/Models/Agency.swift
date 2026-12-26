public struct Agency: Codable, FromCSVLine {
    public let agencyId: String?
    public let agencyName: String
    public let agencyUrl: String
    public let agencyTimezone: String
    public let agencyLang: String?
    public let agencyPhone: String?
    public let agencyFareUrl: String?
    public let agencyEmail: String?

    public init(line: CSVLine) {
        agencyId = line["agency_id"]
        agencyName = line["agency_name"]!
        agencyUrl = line["agency_url"]!
        agencyTimezone = line["agency_timezone"]!
        agencyLang = line["agency_lang"]
        agencyPhone = line["agency_phone"]
        agencyFareUrl = line["agency_fare_url"]
        agencyEmail = line["agency_email"]
    }
}
