public import E2B_Types

extension E2B.Path.Template.Tags {
    public struct Groups: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path.Template.Tags {
    public var groups: E2B.Path.Template.Tags.Groups { .init(contract: contract, templateId: templateId) }
}

extension E2B.Path.Template.Tags.Groups {
    public func list(
        assignmentLimit: Int32? = nil,
        tagsLimit: Int32? = nil,
        tagsCursor: String? = nil,
        search: String? = nil,
        sort: E2BContracts.API.Templates.Tags.Groups.Request.ListQuery.Sort? = nil
    ) async throws(E2B.Failure) -> E2B.TemplateTagGroupsResponse {
        try await self.contract.templates.tags.groups.list(
            templateId: self.templateId,
            E2BContracts.API.Templates.Tags.Groups.Request.ListQuery(assignmentLimit: assignmentLimit, tagsLimit: tagsLimit, tagsCursor: tagsCursor, search: search, sort: sort)
        )
    }
}
