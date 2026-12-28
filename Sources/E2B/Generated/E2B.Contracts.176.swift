public import E2B_Types

extension E2B.Path {
    public struct Admin: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var admin: E2B.Path.Admin { .init(contract: contract) }
}
