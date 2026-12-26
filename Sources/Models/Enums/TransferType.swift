public enum TransferType: Int, Codable, Sendable {
    case recommendedTransferPoint = 0
    case timeTransferPoint = 1
    case minimumTimeTransfer = 2
    case transferNotPossible = 3

    static func from(_ string: String) -> TransferType {
        if let int = Int(string) {
            return TransferType(rawValue: int) ?? .recommendedTransferPoint

        } else {
            return .recommendedTransferPoint
        }
    }
}
