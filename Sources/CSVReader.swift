import Foundation

class CSVReader {
    let reader: StreamReader
    let header: [String]

    init(path: URL) throws {
        guard let reader = StreamReader(path: path) else {
            throw CSVError.unableToCreateReader
        }

        self.reader = reader

        guard let line = self.reader.nextLine() else {
            throw CSVError.emptyFile
        }

        header = line.splitAndClean()
    }

    deinit {
        self.reader.close()
    }
}
