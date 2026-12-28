public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management.Project {
    public struct Member: Sendable {
        package let contract: E2BContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management.Project {
    public func member(_ userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> E2B.Path.Unstable.Management.Project.Member { .init(contract: contract, projectId: projectId, userId: userId) }
}

extension E2B.Path.Unstable.Management.Project.Member {
    public func replace(
        revision: Int64,
        present: Bool,
        isDefault: Bool? = nil,
        role: E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace.Role? = nil,
        identities: [E2B.ManagementProjectMemberIdentity]? = nil
    ) async throws(E2B.Failure) {
        try await self.contract.unstable.management.projects.members.replace(
            projectId: self.projectId,
            userId: self.userId,
            E2BContracts.API.Unstable.Management.Projects.Members.Request.Replace(revision: revision, present: present, isDefault: isDefault, role: role, identities: identities)
        )
    }
}
