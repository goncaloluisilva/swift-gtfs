extension StreamReader: Sequence {
    func makeIterator() -> AnyIterator<String> {
        AnyIterator {
            self.nextLine()
        }
    }
}
