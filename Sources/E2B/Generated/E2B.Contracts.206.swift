public import E2B_Types

extension E2B.Path.Sandbox {
    public struct PausedRetention: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Sandbox {
    public var pausedRetention: E2B.Path.Sandbox.PausedRetention { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Sandbox.PausedRetention {
    public func replace(pausedRetentionSeconds: Int64? = nil) async throws(E2B.Failure) {
        try await self.contract.sandboxes.pausedRetention.replace(sandboxId: self.sandboxId, E2BContracts.API.Sandboxes.PausedRetention.Request.Replace(pausedRetentionSeconds: pausedRetentionSeconds))
    }
}
