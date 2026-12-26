public enum TransfersAllowed: Int, Codable, Sendable {
    case noTransfers = 0
    case oneTransfer = 1
    case twoTransfers = 2
    case unlimitedTransfers = -1

    static func from(_ string: String) -> TransfersAllowed {
        if let int = Int(string) {
            return TransfersAllowed(rawValue: int) ?? .unlimitedTransfers

        } else {
            return .unlimitedTransfers
        }
    }
}
