public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLimitsResponse: Hashable, Sendable, JSON.Coded {
        public var limits: E2B.TeamLimits

        public init(limits: E2B.TeamLimits) {
            self.limits = limits
        }
    }
}
