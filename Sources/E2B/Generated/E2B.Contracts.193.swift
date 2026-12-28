public import E2B_Types

extension E2B.Path.Events {
    public struct Sandboxes: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Events {
    public var sandboxes: E2B.Path.Events.Sandboxes { .init(contract: contract) }
}

extension E2B.Path.Events.Sandboxes {
    public func list(offset: Int32? = nil, limit: Int32? = nil, orderAsc: Bool? = nil, types: [String]? = nil) async throws(E2B.Failure) -> [E2B.SandboxEvent] {
        try await self.contract.events.sandboxes.list(E2BContracts.API.Events.Sandboxes.Request.ListQuery(offset: offset, limit: limit, orderAsc: orderAsc, types: types))
    }
}
