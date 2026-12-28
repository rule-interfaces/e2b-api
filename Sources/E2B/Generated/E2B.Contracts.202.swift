public import E2B_Types

extension E2B.Path.Team.Metrics {
    public struct Max: Sendable {
        package let contract: E2BContracts.API
        package let teamId: String
    }
}

extension E2B.Path.Team.Metrics {
    public var max: E2B.Path.Team.Metrics.Max { .init(contract: contract, teamId: teamId) }
}

extension E2B.Path.Team.Metrics.Max {
    public func get(metric: E2BContracts.API.Teams.Metrics.Max.Request.GetQuery.Metric, start: Int64? = nil, end: Int64? = nil) async throws(E2B.Failure) -> E2B.MaxTeamMetric {
        try await self.contract.teams.metrics.max.get(teamId: self.teamId, E2BContracts.API.Teams.Metrics.Max.Request.GetQuery(metric: metric, start: start, end: end))
    }
}
