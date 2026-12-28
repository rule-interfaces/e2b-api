public import E2B_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension E2B.Path.Template {
    public struct Builds: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path.Template {
    public var builds: E2B.Path.Template.Builds { .init(contract: contract, templateId: templateId) }
}

extension E2B.Path.Template.Builds {
    public func list(
        nextToken: String? = nil,
        limit: Int32? = nil,
        statuses: E2B.Joined<E2BContracts.API.Templates.Builds.Request.ListQuery.Statuses>? = nil,
        tags: E2B.Joined<String>? = nil
    ) async throws(E2B.Failure) -> [E2B.TemplateBuildWithTags] {
        try await self.contract.templates.builds.list(
            templateId: self.templateId,
            E2BContracts.API.Templates.Builds.Request.ListQuery(nextToken: nextToken, limit: limit, statuses: statuses, tags: tags)
        ).body
    }

    public func listReply(
        nextToken: String? = nil,
        limit: Int32? = nil,
        statuses: E2B.Joined<E2BContracts.API.Templates.Builds.Request.ListQuery.Statuses>? = nil,
        tags: E2B.Joined<String>? = nil
    ) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.Templates.Builds.Reply.ListHeaders, [E2B.TemplateBuildWithTags]> {
        try await self.contract.templates.builds.list(
            templateId: self.templateId,
            E2BContracts.API.Templates.Builds.Request.ListQuery(nextToken: nextToken, limit: limit, statuses: statuses, tags: tags)
        )
    }
}
