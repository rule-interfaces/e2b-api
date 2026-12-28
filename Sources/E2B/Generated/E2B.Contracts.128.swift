public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Admin.Sandbox.Builds {
    public struct Restore: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Unstable.Admin.Sandbox.Builds {
    public var restore: E2B.Path.Unstable.Admin.Sandbox.Builds.Restore { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Unstable.Admin.Sandbox.Builds.Restore {
    public func create(buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure) -> E2B.AdminSandboxBuildRestoreResult {
        try await self.contract.unstable.admin.sandboxes.builds.restore.create(sandboxId: self.sandboxId, E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Restore.Request.Create(buildId: buildId))
    }
}
