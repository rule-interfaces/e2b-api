public import E2B_Types

extension E2B.Path.Admin {
    public struct Sandbox: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Admin {
    public func sandbox(_ sandboxId: String) -> E2B.Path.Admin.Sandbox { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Admin.Sandbox {
    public func get() async throws(E2B.Failure) -> E2B.AdminSandbox { try await self.contract.admin.sandboxes.get(sandboxId: self.sandboxId) }
}
