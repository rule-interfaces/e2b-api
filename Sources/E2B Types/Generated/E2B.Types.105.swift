public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneralRegistry: Hashable, Sendable, JSON.Coded {
        public let type: E2B.GeneralRegistry.TypeValue
        public var username: String
        public var password: String

        public init(username: String, password: String) {
            self.username = username
            self.password = password
            self.type = .registry
        }

        private init(type: E2B.GeneralRegistry.TypeValue, username: String, password: String) {
            self.type = type
            self.username = username
            self.password = password
        }
    }
}

extension E2B.GeneralRegistry.TypeValue {
    public var description: String { rawValue }
}

extension E2B.GeneralRegistry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case registry
    }
}
