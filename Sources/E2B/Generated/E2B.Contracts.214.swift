public import E2B_Types

extension E2B.Path.Template.Tags {
    public struct Exists: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path.Template.Tags {
    public var exists: E2B.Path.Template.Tags.Exists { .init(contract: contract, templateId: templateId) }
}

extension E2B.Path.Template.Tags.Exists {
    public func get(tag: String) async throws(E2B.Failure) -> E2B.TemplateTagExistsResponse {
        try await self.contract.templates.tags.exists.get(templateId: self.templateId, E2BContracts.API.Templates.Tags.Exists.Request.GetQuery(tag: tag))
    }
}
