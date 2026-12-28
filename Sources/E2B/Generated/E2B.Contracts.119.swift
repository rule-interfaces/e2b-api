public import E2B_Types

extension E2B.Path.Unstable.Admin.Templates {
    public struct Aliases: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin.Templates {
    public var aliases: E2B.Path.Unstable.Admin.Templates.Aliases { .init(contract: contract) }
}

extension E2B.Path.Unstable.Admin.Templates.Aliases {
    public func create(templateId: String, alias: String) async throws(E2B.Failure) -> E2B.AdminTemplateAlias {
        try await self.contract.unstable.admin.templates.aliases.create(E2BContracts.API.Unstable.Admin.Templates.Aliases.Request.Create(templateId: templateId, alias: alias))
    }
}
