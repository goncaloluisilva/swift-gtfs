extension String {
    func splitAndClean() -> [String] {
        split(separator: ",", omittingEmptySubsequences: false).map {
            String($0)
                .replacingOccurrences(of: "\"", with: "")
                .replacingOccurrences(of: "/r", with: "")
                .trimmingCharacters(in: .whitespacesAndNewlines)
        }
    }
}
