public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminResolvedTemplateAlias: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var namespace: String?

        public init(alias: String, namespace: String? = nil) {
            self.alias = alias
            self.namespace = namespace
        }
    }
}
