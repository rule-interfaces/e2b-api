public import E2B_Types

extension E2B.Path {
    public struct V2: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var v2: E2B.Path.V2 { .init(contract: contract) }
}
