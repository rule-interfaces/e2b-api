public import E2B_Types

extension E2B.Path.Admin {
    public struct Sandboxes: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Admin {
    public var sandboxes: E2B.Path.Admin.Sandboxes { .init(contract: contract) }
}
