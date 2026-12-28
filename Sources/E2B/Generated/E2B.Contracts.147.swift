public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management.Project {
    public struct Settings: Sendable {
        package let contract: E2BContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management.Project {
    public var settings: E2B.Path.Unstable.Management.Project.Settings { .init(contract: contract, projectId: projectId) }
}

extension E2B.Path.Unstable.Management.Project.Settings {
    public func replace(revision: Int64, settings: E2B.ProjectSettings) async throws(E2B.Failure) {
        try await self.contract.unstable.management.projects.settings.replace(
            projectId: self.projectId,
            E2BContracts.API.Unstable.Management.Projects.Settings.Request.Replace(revision: revision, settings: settings)
        )
    }
}
