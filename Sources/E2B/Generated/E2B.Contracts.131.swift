public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Admin.Team {
    public struct Ban: Sendable {
        package let contract: E2BContracts.API
        package let teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Admin.Team {
    public var ban: E2B.Path.Unstable.Admin.Team.Ban { .init(contract: contract, teamId: teamId) }
}

extension E2B.Path.Unstable.Admin.Team.Ban {
    public func replace() async throws(E2B.Failure) -> E2B.AdminTeamBanResult { try await self.contract.unstable.admin.teams.ban.replace(teamId: self.teamId) }

    public func delete() async throws(E2B.Failure) { try await self.contract.unstable.admin.teams.ban.delete(teamId: self.teamId) }
}
