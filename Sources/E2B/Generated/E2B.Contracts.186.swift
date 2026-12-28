public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Admin.Team {
    public struct ApiKey: Sendable {
        package let contract: E2BContracts.API
        package let teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let apiKeyId: String
    }
}

extension E2B.Path.Admin.Team {
    public func apiKey(_ apiKeyId: String) -> E2B.Path.Admin.Team.ApiKey { .init(contract: contract, teamId: teamId, apiKeyId: apiKeyId) }
}

extension E2B.Path.Admin.Team.ApiKey {
    public func delete() async throws(E2B.Failure) { try await self.contract.admin.teams.apiKeys.delete(teamId: self.teamId, apiKeyId: self.apiKeyId) }
}
