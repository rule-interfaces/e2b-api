public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxNetworkRule: Hashable, Sendable, JSON.Coded {
        public var transform: E2B.SandboxNetworkTransform?

        public init(transform: E2B.SandboxNetworkTransform? = nil) {
            self.transform = transform
        }
    }
}
