public import E2B_Types

extension E2B.Path.Unstable.Sandbox {
    public struct Record: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Unstable.Sandbox {
    public var record: E2B.Path.Unstable.Sandbox.Record { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Unstable.Sandbox.Record {
    public func get() async throws(E2B.Failure) -> E2B.SandboxRecord { try await self.contract.unstable.sandboxes.record.get(sandboxId: self.sandboxId) }
}
