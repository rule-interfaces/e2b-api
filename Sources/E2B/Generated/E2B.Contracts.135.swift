public import E2B_Types

extension E2B.Path.Unstable.Management {
    public struct Telemetry: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Management {
    public var telemetry: E2B.Path.Unstable.Management.Telemetry { .init(contract: contract) }
}
