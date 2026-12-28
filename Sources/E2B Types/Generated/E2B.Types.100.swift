import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxIamToken: Hashable, Sendable, JSON.Coded {
        public var audience: String
        @Named("tokenType")
        public var tokenType: String

        public init(audience: String, tokenType: String) {
            self.audience = audience
            self.tokenType = tokenType
        }
    }
}
