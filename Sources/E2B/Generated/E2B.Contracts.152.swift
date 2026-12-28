public import E2B_Types

extension E2B.Path.Unstable.Team {
    public struct Status: Sendable {
        package let contract: E2BContracts.API
        package let teamId: String
    }
}

extension E2B.Path.Unstable.Team {
    public var status: E2B.Path.Unstable.Team.Status { .init(contract: contract, teamId: teamId) }
}

extension E2B.Path.Unstable.Team.Status {
    public func get() async throws(E2B.Failure) -> E2B.TeamStatusResponse { try await self.contract.unstable.teams.status.get(teamId: self.teamId) }
}
