public import E2B_Types

extension E2B.Path.Unstable.Admin {
    public struct Sandbox: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Unstable.Admin {
    public func sandbox(_ sandboxId: String) -> E2B.Path.Unstable.Admin.Sandbox { .init(contract: contract, sandboxId: sandboxId) }
}
