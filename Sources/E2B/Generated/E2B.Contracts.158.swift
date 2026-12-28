public import E2B_Types
public import Form

extension E2B.Path.Sandboxes {
    public struct Metrics: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Sandboxes {
    public var metrics: E2B.Path.Sandboxes.Metrics { .init(contract: contract) }
}

extension E2B.Path.Sandboxes.Metrics {
    public func get(sandboxIds: E2B.Joined<String>) async throws(E2B.Failure) -> E2B.SandboxesWithMetrics {
        try await self.contract.sandboxes.metrics.get(E2BContracts.API.Sandboxes.Metrics.Request.GetQuery(sandboxIds: sandboxIds))
    }
}
