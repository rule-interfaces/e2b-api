public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterTeamListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [E2B.ClusterTeamListItem]
        public var total: Int64

        public init(items: [E2B.ClusterTeamListItem], total: Int64) {
            self.items = items
            self.total = total
        }
    }
}
