import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPRegistry: Hashable, Sendable, JSON.Coded {
        public let type: E2B.GCPRegistry.TypeValue
        @Named("serviceAccountJson")
        public var serviceAccountJson: String

        public init(serviceAccountJson: String) {
            self.serviceAccountJson = serviceAccountJson
            self.type = .gcp
        }

        private init(type: E2B.GCPRegistry.TypeValue, serviceAccountJson: String) {
            self.type = type
            self.serviceAccountJson = serviceAccountJson
        }
    }
}

extension E2B.GCPRegistry.TypeValue {
    public var description: String { rawValue }
}

extension E2B.GCPRegistry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcp
    }
}
