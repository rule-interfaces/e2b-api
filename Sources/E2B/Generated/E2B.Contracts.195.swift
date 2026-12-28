public import E2B_Types

extension E2B.Path.Events {
    public struct Sandbox: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Events {
    public func sandbox(_ sandboxId: String) -> E2B.Path.Events.Sandbox { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Events.Sandbox {
    public func list(offset: Int32? = nil, limit: Int32? = nil, orderAsc: Bool? = nil, types: [String]? = nil) async throws(E2B.Failure) -> [E2B.SandboxEvent] {
        try await self.contract.events.sandboxes.list(
            sandboxId: self.sandboxId,
            E2BContracts.API.Events.Sandboxes.Request.ListSandboxIdQuery(offset: offset, limit: limit, orderAsc: orderAsc, types: types)
        )
    }
}
