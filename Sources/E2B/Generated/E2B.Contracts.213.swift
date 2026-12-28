public import E2B_Types

extension E2B.Path.Template.Tags {
    public struct Count: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path.Template.Tags {
    public var count: E2B.Path.Template.Tags.Count { .init(contract: contract, templateId: templateId) }
}

extension E2B.Path.Template.Tags.Count {
    public func get() async throws(E2B.Failure) -> E2B.TemplateTagsCountResponse { try await self.contract.templates.tags.count.get(templateId: self.templateId) }
}
