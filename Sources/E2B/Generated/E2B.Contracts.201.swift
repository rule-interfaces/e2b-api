public import E2B_Types

extension E2B.Path.Team {
    public struct Metrics: Sendable {
        package let contract: E2BContracts.API
        package let teamId: String
    }
}

extension E2B.Path.Team {
    public var metrics: E2B.Path.Team.Metrics { .init(contract: contract, teamId: teamId) }
}

extension E2B.Path.Team.Metrics {
    public func list(start: Int64? = nil, end: Int64? = nil) async throws(E2B.Failure) -> [E2B.TeamMetric] {
        try await self.contract.teams.metrics.list(teamId: self.teamId, E2BContracts.API.Teams.Metrics.Request.ListQuery(start: start, end: end))
    }
}
