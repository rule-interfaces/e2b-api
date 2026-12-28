public import E2B_Types

extension E2B.Path.V2 {
    public struct Template: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path.V2 {
    public func template(_ templateId: String) -> E2B.Path.V2.Template { .init(contract: contract, templateId: templateId) }
}

extension E2B.Path.V2.Template {
    public func get() async throws(E2B.Failure) -> E2B.TemplateV2 { try await self.contract.v2.templates.get(templateId: self.templateId) }

    public func update(public: Bool? = nil) async throws(E2B.Failure) -> E2B.TemplateUpdateResponse {
        try await self.contract.v2.templates.update(templateId: self.templateId, E2BContracts.API.V2.Templates.Request.Update(public: `public`))
    }
}
