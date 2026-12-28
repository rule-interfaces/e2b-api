public import Coder
public import E2B_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management {
    public struct Project: Sendable {
        package let contract: E2BContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management {
    public func project(_ projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> E2B.Path.Unstable.Management.Project { .init(contract: contract, projectId: projectId) }
}

extension E2B.Path.Unstable.Management.Project {
    public func replace(name: String, slug: String, email: String, clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(E2B.Failure) -> E2B.ManagementProject {
        try await self.contract.unstable.management.projects.replace(
            projectId: self.projectId,
            E2BContracts.API.Unstable.Management.Projects.Request.Replace(name: name, slug: slug, email: email, clusterId: clusterId)
        ).body
    }

    public func delete() async throws(E2B.Failure) { try await self.contract.unstable.management.projects.delete(projectId: self.projectId) }

    public func replaceReply(
        name: String,
        slug: String,
        email: String,
        clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(E2B.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, E2B.ManagementProject> {
        try await self.contract.unstable.management.projects.replace(
            projectId: self.projectId,
            E2BContracts.API.Unstable.Management.Projects.Request.Replace(name: name, slug: slug, email: email, clusterId: clusterId)
        )
    }
}
