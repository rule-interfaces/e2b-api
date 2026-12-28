public import E2B_Types

extension E2B.Path.Unstable {
    public struct Admin: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable {
    public var admin: E2B.Path.Unstable.Admin { .init(contract: contract) }
}
