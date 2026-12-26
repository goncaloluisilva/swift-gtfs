public struct CSVLine: Sendable {
    public let header: [String: Int]
    public let values: [String]

    public init(header: [String: Int], values: [String]) {
        self.header = header
        self.values = values
    }

    public subscript(key: String) -> String? {
        guard let i = header[key], i < values.count else { return nil }
        return values[i]
    }

    public var keys: [String] {
        header.sorted { $0.value < $1.value }.map(\.key)
    }

    public var dict: [String: String] {
        Dictionary(
            header.compactMap { key, i in i < values.count ? (key, values[i]) : nil },
            uniquingKeysWith: { first, _ in first }
        )
    }
}
