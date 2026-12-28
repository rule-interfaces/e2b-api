public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryNames: Hashable, Sendable, JSON.Coded {
        public var teams: [String: E2B.TelemetryTeamName]
        public var clusters: [E2B.TelemetryClusterName]

        public init(teams: [String: E2B.TelemetryTeamName], clusters: [E2B.TelemetryClusterName]) {
            self.teams = teams
            self.clusters = clusters
        }
    }
}
