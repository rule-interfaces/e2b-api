public import E2B_Types

extension E2B.Path {
    public struct Volumecontent: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var volumecontent: E2B.Path.Volumecontent { .init(contract: contract) }
}
