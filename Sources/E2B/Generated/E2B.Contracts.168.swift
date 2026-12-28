public import E2B_Types

extension E2B.Path {
    public struct V3: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var v3: E2B.Path.V3 { .init(contract: contract) }
}
