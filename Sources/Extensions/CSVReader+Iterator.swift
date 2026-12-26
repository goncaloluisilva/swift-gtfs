extension CSVReader: IteratorProtocol {
    typealias Element = CSVLine

    func next() -> CSVLine? {
        guard let line = reader.nextLine() else {
            return nil
        }

        return CSVLine(
            keys: header,
            values: line.splitAndClean()
        )
    }
}
