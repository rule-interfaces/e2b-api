public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Admin.Team.Builds {
    public struct Cancel: Sendable {
        package let contract: E2BContracts.API
        package let teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Admin.Team.Builds {
    public var cancel: E2B.Path.Admin.Team.Builds.Cancel { .init(contract: contract, teamId: teamId) }
}

extension E2B.Path.Admin.Team.Builds.Cancel {
    public func create() async throws(E2B.Failure) -> E2B.AdminBuildCancelResult { try await self.contract.admin.teams.builds.cancel.create(teamId: self.teamId) }
}
