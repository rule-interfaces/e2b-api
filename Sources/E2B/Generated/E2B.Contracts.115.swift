public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Admin.Teams {
    public struct Bans: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin.Teams {
    public var bans: E2B.Path.Unstable.Admin.Teams.Bans { .init(contract: contract) }
}

extension E2B.Path.Unstable.Admin.Teams.Bans {
    public func create(teamIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(E2B.Failure) -> E2B.AdminTeamsBanResult {
        try await self.contract.unstable.admin.teams.bans.create(E2BContracts.API.Unstable.Admin.Teams.Bans.Request.Create(teamIds: teamIds))
    }
}
