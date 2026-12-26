public struct Route: Codable, FromCSVLine {
    public let routeId: String
    public let agencyId: String?
    public let routeShortName: String?
    public let routeLongName: String?
    public let routeDesc: String?
    public let routeType: RouteType
    public let routeUrl: String?
    public let routeColor: String?
    public let routeTextColor: String?
    public let routeSortOrder: Int?

    public init(line: CSVLine) {
        routeId = line["route_id"]!
        agencyId = line["agency_id"]
        routeShortName = line["route_short_name"]
        routeLongName = line["route_long_name"]
        routeDesc = line["route_desc"]
        routeType = RouteType.from(line["route_type"])!
        routeUrl = line["route_url"]
        routeColor = line["route_color"]
        routeTextColor = line["route_text_color"]
        routeSortOrder = Int.from(line["route_sort_order"])
    }
}
