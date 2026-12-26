public enum PaymentMethod: Int, Codable, Sendable {
    case farePaidOnBoard = 0
    case fareMustBePaidBeforeBoarding = 1

    static func from(_ string: String) -> PaymentMethod {
        if let int = Int(string) {
            return PaymentMethod(rawValue: int) ?? .farePaidOnBoard

        } else {
            return .farePaidOnBoard
        }
    }
}
