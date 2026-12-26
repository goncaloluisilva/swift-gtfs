public protocol FromCSVLine: Sendable {
    init(line: CSVLine)
}
