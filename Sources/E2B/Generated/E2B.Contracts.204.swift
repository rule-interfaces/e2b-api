public import E2B_Types

extension E2B.Path.Sandbox {
    public struct Metrics: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Sandbox {
    public var metrics: E2B.Path.Sandbox.Metrics { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Sandbox.Metrics {
    public func list(start: Int64? = nil, end: Int64? = nil) async throws(E2B.Failure) -> [E2B.SandboxMetric] {
        try await self.contract.sandboxes.metrics.list(sandboxId: self.sandboxId, E2BContracts.API.Sandboxes.Metrics.Request.ListQuery(start: start, end: end))
    }
}
