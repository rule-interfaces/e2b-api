public import E2B_Types

extension E2B.Path.Sandbox {
    public struct Logs: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Sandbox {
    public var logs: E2B.Path.Sandbox.Logs { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Sandbox.Logs {
    public func get(start: Int64? = nil, limit: Int32? = nil) async throws(E2B.Failure) -> E2B.SandboxLogs {
        try await self.contract.sandboxes.logs.get(sandboxId: self.sandboxId, E2BContracts.API.Sandboxes.Logs.Request.GetQuery(start: start, limit: limit))
    }
}
