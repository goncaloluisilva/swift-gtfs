public enum HasRole: Int, Codable, Sendable {
    case organizationDoesNotHaveRole = 0
    case organizationDoesHaveRole = 1

    static func from(_ string: String?) -> HasRole? {
        if let string = string {
            if let int = Int(string) {
                return HasRole(rawValue: int) ?? .organizationDoesNotHaveRole

            } else {
                return .organizationDoesNotHaveRole
            }

        } else {
            return .organizationDoesNotHaveRole
        }
    }
}
