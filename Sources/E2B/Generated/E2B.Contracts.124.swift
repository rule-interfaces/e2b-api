public import E2B_Types

extension E2B.Path.Unstable.Admin.Templates {
    public struct Template: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path.Unstable.Admin.Templates {
    public func template(_ templateId: String) -> E2B.Path.Unstable.Admin.Templates.Template { .init(contract: contract, templateId: templateId) }
}

extension E2B.Path.Unstable.Admin.Templates.Template {
    public func update(description: String? = nil) async throws(E2B.Failure) -> E2B.AdminDefaultTemplate {
        try await self.contract.unstable.admin.templates.defaults.update(templateId: self.templateId, E2BContracts.API.Unstable.Admin.Templates.Defaults.Request.Update(description: description))
    }

    public func delete() async throws(E2B.Failure) { try await self.contract.unstable.admin.templates.defaults.delete(templateId: self.templateId) }
}
