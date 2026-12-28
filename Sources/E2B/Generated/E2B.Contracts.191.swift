public import E2B_Types

extension E2B.Path {
    public struct Clusters: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var clusters: E2B.Path.Clusters { .init(contract: contract) }
}
