extension Float {
    static func from(_ string: String?) -> Float? {
        if let string = string {
            return Float(string)

        } else {
            return nil
        }
    }
}
