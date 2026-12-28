public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Admin.Team.Sandboxes {
    public struct Kill: Sendable {
        package let contract: E2BContracts.API
        package let teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Admin.Team.Sandboxes {
    public var kill: E2B.Path.Admin.Team.Sandboxes.Kill { .init(contract: contract, teamId: teamId) }
}

extension E2B.Path.Admin.Team.Sandboxes.Kill {
    public func create() async throws(E2B.Failure) -> E2B.AdminSandboxKillResult { try await self.contract.admin.teams.sandboxes.kill.create(teamId: self.teamId) }
}
