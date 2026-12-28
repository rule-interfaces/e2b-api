public import E2B_Types

extension E2B.Path.Unstable.Admin {
    public struct Clusters: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin {
    public var clusters: E2B.Path.Unstable.Admin.Clusters { .init(contract: contract) }
}
