public import E2B_Types

extension E2B.Path.Templates {
    public struct Aliases: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Templates {
    public var aliases: E2B.Path.Templates.Aliases { .init(contract: contract) }
}
