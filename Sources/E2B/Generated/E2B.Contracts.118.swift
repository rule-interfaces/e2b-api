public import E2B_Types

extension E2B.Path.Unstable.Admin {
    public struct Templates: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin {
    public var templates: E2B.Path.Unstable.Admin.Templates { .init(contract: contract) }
}
