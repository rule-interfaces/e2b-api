public import E2B_Types

extension E2B.Path.Unstable.Admin.Templates {
    public struct Defaults: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin.Templates {
    public var defaults: E2B.Path.Unstable.Admin.Templates.Defaults { .init(contract: contract) }
}

extension E2B.Path.Unstable.Admin.Templates.Defaults {
    public func create(templateId: String, description: String? = nil) async throws(E2B.Failure) -> E2B.AdminDefaultTemplate {
        try await self.contract.unstable.admin.templates.defaults.create(E2BContracts.API.Unstable.Admin.Templates.Defaults.Request.Create(templateId: templateId, description: description))
    }
}
