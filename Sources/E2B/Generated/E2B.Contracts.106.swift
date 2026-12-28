public import E2B_Types

extension E2B.Path.Unstable {
    public struct Sandboxes: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable {
    public var sandboxes: E2B.Path.Unstable.Sandboxes { .init(contract: contract) }
}
