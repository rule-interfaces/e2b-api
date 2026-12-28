public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxIam: Hashable, Sendable, JSON.Coded {
        public var tokens: [String: E2B.SandboxIamToken]?

        public init(tokens: [String: E2B.SandboxIamToken]? = nil) {
            self.tokens = tokens
        }
    }
}
