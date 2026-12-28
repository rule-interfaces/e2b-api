public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var names: [String]

        public init(names: [String]) {
            self.names = names
        }
    }
}
