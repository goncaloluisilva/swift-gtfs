import Foundation

public enum CSVReader {
    /// Reads and parses a whole CSV file off the caller's actor.
    @concurrent
    public static func read<T: FromCSVLine>(_ url: URL) async throws -> [T] {
        var index: [String: Int]?
        var result: [T] = []

        for try await line in url.lines {
            if let index {
                result.append(T(line: CSVLine(header: index, values: line.splitAndClean())))
            } else {
                let names = line.splitAndClean()
                index = Dictionary(
                    names.enumerated().map { ($0.element, $0.offset) },
                    uniquingKeysWith: { first, _ in first }
                )
            }
        }

        guard index != nil else { throw CSVError.emptyFile }
        return result
    }
}
