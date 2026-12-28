public import E2B_Types

extension E2B.Path.Templates {
    public struct Alias: Sendable {
        package let contract: E2BContracts.API
        package let alias: String
    }
}

extension E2B.Path.Templates {
    public func alias(_ alias: String) -> E2B.Path.Templates.Alias { .init(contract: contract, alias: alias) }
}

extension E2B.Path.Templates.Alias {
    public func get() async throws(E2B.Failure) -> E2B.TemplateAliasResponse { try await self.contract.templates.aliases.get(alias: self.alias) }
}
