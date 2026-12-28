public import E2B_Types

extension E2B.Path.Unstable.Management {
    public struct Clusters: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Management {
    public var clusters: E2B.Path.Unstable.Management.Clusters { .init(contract: contract) }
}
