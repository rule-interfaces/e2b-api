public import E2B_Types

extension E2B.Path {
    public struct Events: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var events: E2B.Path.Events { .init(contract: contract) }
}
