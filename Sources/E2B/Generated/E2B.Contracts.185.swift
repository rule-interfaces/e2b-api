public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Admin.Team {
    public struct ApiKeys: Sendable {
        package let contract: E2BContracts.API
        package let teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Admin.Team {
    public var apiKeys: E2B.Path.Admin.Team.ApiKeys { .init(contract: contract, teamId: teamId) }
}

extension E2B.Path.Admin.Team.ApiKeys {
    public func list() async throws(E2B.Failure) -> [E2B.TeamAPIKey] { try await self.contract.admin.teams.apiKeys.list(teamId: self.teamId) }

    public func create(name: String) async throws(E2B.Failure) -> E2B.CreatedTeamAPIKey {
        try await self.contract.admin.teams.apiKeys.create(teamId: self.teamId, E2BContracts.API.Admin.Teams.ApiKeys.Request.Create(name: name))
    }
}
