public struct FareAttribute: Codable, FromCSVLine {
    public let fareId: String
    public let price: Float
    public let currencyType: String
    public let paymentMethod: PaymentMethod
    public let transfers: TransfersAllowed
    public let agencyId: String?
    public let transferDuration: Int?

    public init(line: CSVLine) {
        fareId = line["fare_id"]!
        price = Float.from(line["price"]!)!
        currencyType = line["currency_type"]!
        paymentMethod = PaymentMethod.from(line["payment_method"]!)
        transfers = TransfersAllowed.from(line["transfers"]!)
        agencyId = line["agency_id"]
        transferDuration = Int.from(line["transfer_duration"])
    }
}
