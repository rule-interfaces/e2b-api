public import E2B_Types

extension E2B.Path.Unstable {
    public struct Management: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable {
    public var management: E2B.Path.Unstable.Management { .init(contract: contract) }
}
