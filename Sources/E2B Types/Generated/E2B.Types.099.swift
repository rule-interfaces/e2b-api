public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxNetworkTransform: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}
