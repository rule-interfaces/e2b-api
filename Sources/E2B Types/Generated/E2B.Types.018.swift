public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterTeamCountList: Hashable, Sendable, JSON.Coded {
        public var items: [E2B.ClusterTeamCount]

        public init(items: [E2B.ClusterTeamCount]) {
            self.items = items
        }
    }
}
