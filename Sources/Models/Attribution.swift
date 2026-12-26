public struct Attribution: Codable, FromCSVLine {
    public let attributionId: String?
    public let agencyId: String?
    public let routeId: String?
    public let tripId: String?
    public let organizationName: String
    public let isProducer: HasRole?
    public let isOperator: HasRole?
    public let isAuthority: HasRole?
    public let attributionUrl: String?
    public let attributionEmail: String?
    public let attributionPhone: String?

    public init(line: CSVLine) {
        attributionId = line["attribution_id"]
        agencyId = line["agency_id"]
        routeId = line["route_id"]
        tripId = line["trip_id"]
        organizationName = line["organization_name"]!
        isProducer = HasRole.from(line["is_producer"])
        isOperator = HasRole.from(line["is_operator"])
        isAuthority = HasRole.from(line["is_authority"])
        attributionUrl = line["attribution_url"]
        attributionEmail = line["attribution_email"]
        attributionPhone = line["attribution_phone"]
    }
}
