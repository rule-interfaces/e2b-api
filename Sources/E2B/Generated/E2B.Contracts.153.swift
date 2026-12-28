public import E2B_Types

extension E2B.Path.Unstable.Team {
    public struct Limits: Sendable {
        package let contract: E2BContracts.API
        package let teamId: String
    }
}

extension E2B.Path.Unstable.Team {
    public var limits: E2B.Path.Unstable.Team.Limits { .init(contract: contract, teamId: teamId) }
}

extension E2B.Path.Unstable.Team.Limits {
    public func get() async throws(E2B.Failure) -> E2B.TeamLimitsResponse { try await self.contract.unstable.teams.limits.get(teamId: self.teamId) }
}
