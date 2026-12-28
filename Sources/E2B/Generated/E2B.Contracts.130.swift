public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Admin.Team {
    public struct SchedulingLabels: Sendable {
        package let contract: E2BContracts.API
        package let teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Admin.Team {
    public var schedulingLabels: E2B.Path.Unstable.Admin.Team.SchedulingLabels { .init(contract: contract, teamId: teamId) }
}

extension E2B.Path.Unstable.Admin.Team.SchedulingLabels {
    public func replace(labels: [String]) async throws(E2B.Failure) -> E2B.AdminTeamSchedulingLabels {
        try await self.contract.unstable.admin.teams.schedulingLabels.replace(teamId: self.teamId, E2BContracts.API.Unstable.Admin.Teams.SchedulingLabels.Request.Replace(labels: labels))
    }
}
