import Foundation

public final class GTFS: Sendable {
    public let agencies: [Agency]
    public let stops: [Stop]
    public let routes: [Route]
    public let trips: [Trip]
    public let stopTimes: [StopTime]
    public let calendar: [GTFSCalendar]?
    public let calendarDates: [CalendarDate]?
    public let fareAttributes: [FareAttribute]?
    public let fareRules: [FareRule]?
    public let shapes: [Shape]?
    public let frequencies: [Frequency]?
    public let transfers: [Transfer]?
    public let pathways: [Pathway]?
    public let levels: [Level]?
    public let feedInformation: [FeedInfo]?
    public let translations: [Translation]?
    public let attributions: [Attribution]?

    public init(path: String) async throws {
        let base = URL(fileURLWithPath: path)
        func file(_ name: String) -> URL { base.appendingPathComponent(name) }

        // Required
        async let agencies: [Agency] = CSVReader.read(file("agency.txt"))
        async let stops: [Stop] = CSVReader.read(file("stops.txt"))
        async let routes: [Route] = CSVReader.read(file("routes.txt"))
        async let trips: [Trip] = CSVReader.read(file("trips.txt"))
        async let stopTimes: [StopTime] = CSVReader.read(file("stop_times.txt"))

        // Conditionally required and optional
        async let calendar: [GTFSCalendar]? = try? CSVReader.read(file("calendar.txt"))
        async let calendarDates: [CalendarDate]? = try? CSVReader.read(file("calendar_dates.txt"))
        async let fareAttributes: [FareAttribute]? = try? CSVReader.read(file("fare_attributes.txt"))
        async let fareRules: [FareRule]? = try? CSVReader.read(file("fare_rules.txt"))
        async let shapes: [Shape]? = try? CSVReader.read(file("shapes.txt"))
        async let frequencies: [Frequency]? = try? CSVReader.read(file("frequencies.txt"))
        async let transfers: [Transfer]? = try? CSVReader.read(file("transfers.txt"))
        async let pathways: [Pathway]? = try? CSVReader.read(file("pathways.txt"))
        async let levels: [Level]? = try? CSVReader.read(file("levels.txt"))
        async let feedInformation: [FeedInfo]? = try? CSVReader.read(file("feed_info.txt"))
        async let translations: [Translation]? = try? CSVReader.read(file("translations.txt"))
        async let attributions: [Attribution]? = try? CSVReader.read(file("attributions.txt"))

        self.agencies = try await agencies
        self.stops = try await stops
        self.routes = try await routes
        self.trips = try await trips
        self.stopTimes = try await stopTimes

        self.calendar = await calendar
        self.calendarDates = await calendarDates
        self.fareAttributes = await fareAttributes
        self.fareRules = await fareRules
        self.shapes = await shapes
        self.frequencies = await frequencies
        self.transfers = await transfers
        self.pathways = await pathways
        self.levels = await levels
        self.feedInformation = await feedInformation
        self.translations = await translations
        self.attributions = await attributions
    }
}
