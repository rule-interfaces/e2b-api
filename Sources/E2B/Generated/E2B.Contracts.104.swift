public import E2B_Types

extension E2B.Path {
    public struct Unstable: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var unstable: E2B.Path.Unstable { .init(contract: contract) }
}
