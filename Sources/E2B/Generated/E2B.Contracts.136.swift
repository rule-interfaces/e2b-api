public import E2B_Types

extension E2B.Path.Unstable.Management.Telemetry {
    public struct Names: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Management.Telemetry {
    public var names: E2B.Path.Unstable.Management.Telemetry.Names { .init(contract: contract) }
}

extension E2B.Path.Unstable.Management.Telemetry.Names {
    public func get() async throws(E2B.Failure) -> E2B.TelemetryNames { try await self.contract.unstable.management.telemetry.names.get() }
}
