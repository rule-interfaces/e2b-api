public import E2B_Types

extension E2B.Path.Unstable.Admin.Templates {
    public struct Lookup: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin.Templates {
    public var lookup: E2B.Path.Unstable.Admin.Templates.Lookup { .init(contract: contract) }
}

extension E2B.Path.Unstable.Admin.Templates.Lookup {
    public func get(query: String) async throws(E2B.Failure) -> E2B.AdminTemplateLookup {
        try await self.contract.unstable.admin.templates.lookup.get(E2BContracts.API.Unstable.Admin.Templates.Lookup.Request.GetQuery(query: query))
    }
}
