public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTeamSchedulingLabels: Hashable, Sendable, JSON.Coded {
        public var labels: [String]

        public init(labels: [String]) {
            self.labels = labels
        }
    }
}
