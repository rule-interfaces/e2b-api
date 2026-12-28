public import E2B_Types

extension E2B.Path.Template {
    public struct Tags: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path.Template {
    public var tags: E2B.Path.Template.Tags { .init(contract: contract, templateId: templateId) }
}

extension E2B.Path.Template.Tags {
    public func list() async throws(E2B.Failure) -> [E2B.TemplateTag] { try await self.contract.templates.tags.list(templateId: self.templateId) }
}
