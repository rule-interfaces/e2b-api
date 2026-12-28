public import E2B_Types

extension E2B.Path {
    public struct Health: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var health: E2B.Path.Health { .init(contract: contract) }
}

extension E2B.Path.Health {
    public func get() async throws(E2B.Failure) -> String { try await self.contract.health.get() }
}
