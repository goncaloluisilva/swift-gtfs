extension Int {
    static func from(_ string: String?) -> Int? {
        if let string = string {
            return Int(string)

        } else {
            return nil
        }
    }
}
