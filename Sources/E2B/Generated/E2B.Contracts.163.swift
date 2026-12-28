public import E2B_Types

extension E2B.Path.V2.Sandbox {
    public struct Logs: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.V2.Sandbox {
    public var logs: E2B.Path.V2.Sandbox.Logs { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.V2.Sandbox.Logs {
    public func get(
        cursor: Int64? = nil,
        limit: Int32? = nil,
        direction: E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Direction? = nil,
        level: E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Level? = nil,
        search: String? = nil
    ) async throws(E2B.Failure) -> E2B.SandboxLogsV2Response {
        try await self.contract.v2.sandboxes.logs.get(
            sandboxId: self.sandboxId,
            E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery(cursor: cursor, limit: limit, direction: direction, level: level, search: search)
        )
    }
}
