public struct CSVLine {
    public let keys: [String]
    public let values: [String]

    public var dict: [String: String] {
        Dictionary(uniqueKeysWithValues: zip(keys, values))
    }

    public subscript(key: String) -> String? {
        guard let index = keys.firstIndex(of: key) else {
            return nil
        }

        return values[index]
    }
}
