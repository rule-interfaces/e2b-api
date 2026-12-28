public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesWithMetrics: Hashable, Sendable, JSON.Coded {
        public var sandboxes: JSON

        public init(sandboxes: JSON) {
            self.sandboxes = sandboxes
        }
    }
}
