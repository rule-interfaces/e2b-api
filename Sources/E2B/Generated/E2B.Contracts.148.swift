public import Coder
public import E2B_Types
public import IETF_RFC_3339
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management.Project {
    public struct Block: Sendable {
        package let contract: E2BContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management.Project {
    public var block: E2B.Path.Unstable.Management.Project.Block { .init(contract: contract, projectId: projectId) }
}

extension E2B.Path.Unstable.Management.Project.Block {
    public func replace(revision: Int64, blocked: Bool, reason: String? = nil, decidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(E2B.Failure) {
        try await self.contract.unstable.management.projects.block.replace(
            projectId: self.projectId,
            E2BContracts.API.Unstable.Management.Projects.Block.Request.Replace(revision: revision, blocked: blocked, reason: reason, decidedAt: decidedAt)
        )
    }
}
