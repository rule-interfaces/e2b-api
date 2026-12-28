public import E2B_Types

extension E2B.Path.Unstable {
    public struct Templates: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable {
    public var templates: E2B.Path.Unstable.Templates { .init(contract: contract) }
}
