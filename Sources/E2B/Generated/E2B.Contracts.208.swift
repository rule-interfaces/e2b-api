public import E2B_Types
public import HTTP
public import HTTP_Router_Reply

extension E2B.Path {
    public struct Template: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path {
    public func template(_ templateId: String) -> E2B.Path.Template { .init(contract: contract, templateId: templateId) }
}

extension E2B.Path.Template {
    public func get(nextToken: String? = nil, limit: Int32? = nil) async throws(E2B.Failure) -> E2B.TemplateWithBuilds {
        try await self.contract.templates.get(templateId: self.templateId, E2BContracts.API.Templates.Request.GetQuery(nextToken: nextToken, limit: limit)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(public: Bool? = nil) async throws(E2B.Failure) {
        try await self.contract.templates.update(templateId: self.templateId, E2BContracts.API.Templates.Request.Update(public: `public`))
    }

    public func delete() async throws(E2B.Failure) { try await self.contract.templates.delete(templateId: self.templateId) }

    public func getReply(nextToken: String? = nil, limit: Int32? = nil) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.Templates.Reply.GetHeaders, E2B.TemplateWithBuilds> {
        try await self.contract.templates.get(templateId: self.templateId, E2BContracts.API.Templates.Request.GetQuery(nextToken: nextToken, limit: limit))
    }
}
