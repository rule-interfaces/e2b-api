public import E2B_Types

extension E2B.Path.Template.Tag {
    public struct Assignments: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
        package let tag: String
    }
}

extension E2B.Path.Template.Tag {
    public var assignments: E2B.Path.Template.Tag.Assignments { .init(contract: contract, templateId: templateId, tag: tag) }
}

extension E2B.Path.Template.Tag.Assignments {
    public func list(cursor: String? = nil, limit: Int32? = nil) async throws(E2B.Failure) -> E2B.TemplateTagAssignmentsResponse {
        try await self.contract.templates.tags.assignments.list(templateId: self.templateId, tag: self.tag, E2BContracts.API.Templates.Tags.Assignments.Request.ListQuery(cursor: cursor, limit: limit))
    }
}
