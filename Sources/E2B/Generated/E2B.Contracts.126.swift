public import E2B_Types

extension E2B.Path.Unstable.Admin.Sandbox {
    public struct Overview: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Unstable.Admin.Sandbox {
    public var overview: E2B.Path.Unstable.Admin.Sandbox.Overview { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Unstable.Admin.Sandbox.Overview {
    public func get() async throws(E2B.Failure) -> E2B.AdminSandboxOverview { try await self.contract.unstable.admin.sandboxes.overview.get(sandboxId: self.sandboxId) }
}
