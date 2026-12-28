public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTemplateAliasResolveResponse: Hashable, Sendable, JSON.Coded {
        public var results: [E2B.AdminTemplateAliasResolution]

        public init(results: [E2B.AdminTemplateAliasResolution]) {
            self.results = results
        }
    }
}
