public struct FeedInfo: Codable, FromCSVLine {
    public let feedPublisherName: String
    public let feedPublisherUrl: String
    public let feedLang: String
    public let feedStartDate: String?
    public let feedEndDate: String?
    public let feedVersion: String?
    public let feedContactEmail: String?
    public let feedContactUrl: String?

    public init(line: CSVLine) {
        feedPublisherName = line["feed_publisher_name"]!
        feedPublisherUrl = line["feed_publisher_url"]!
        feedLang = line["feed_lang"]!
        feedStartDate = line["feed_start_date"]
        feedEndDate = line["feed_end_date"]
        feedVersion = line["feed_version"]
        feedContactEmail = line["feed_contact_email"]
        feedContactUrl = line["feed_contact_url"]
    }
}
