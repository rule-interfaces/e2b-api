public import E2B_Types

extension E2B.Path.Unstable.Admin.Templates.Aliases {
    public struct Resolve: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin.Templates.Aliases {
    public var resolve: E2B.Path.Unstable.Admin.Templates.Aliases.Resolve { .init(contract: contract) }
}

extension E2B.Path.Unstable.Admin.Templates.Aliases.Resolve {
    public func create(namespace: String, names: [String]) async throws(E2B.Failure) -> E2B.AdminTemplateAliasResolveResponse {
        try await self.contract.unstable.admin.templates.aliases.resolve.create(E2BContracts.API.Unstable.Admin.Templates.Aliases.Resolve.Request.Create(namespace: namespace, names: names))
    }
}
