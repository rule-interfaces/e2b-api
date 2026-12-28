public import E2B_Types

extension E2B.Path.Unstable.Admin {
    public struct Sandboxes: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin {
    public var sandboxes: E2B.Path.Unstable.Admin.Sandboxes { .init(contract: contract) }
}
