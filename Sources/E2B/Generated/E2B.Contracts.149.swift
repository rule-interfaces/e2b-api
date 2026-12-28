public import Coder
public import E2B_Types
public import IETF_RFC_3339
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management.Project {
    public struct Ban: Sendable {
        package let contract: E2BContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management.Project {
    public var ban: E2B.Path.Unstable.Management.Project.Ban { .init(contract: contract, projectId: projectId) }
}

extension E2B.Path.Unstable.Management.Project.Ban {
    public func replace(revision: Int64, banned: Bool, decidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(E2B.Failure) {
        try await self.contract.unstable.management.projects.ban.replace(
            projectId: self.projectId,
            E2BContracts.API.Unstable.Management.Projects.Ban.Request.Replace(revision: revision, banned: banned, decidedAt: decidedAt)
        )
    }
}
