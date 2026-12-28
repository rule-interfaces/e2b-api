public import E2B_Types
public import HTTP
public import HTTP_Router_Reply

extension E2B.Path.V2 {
    public struct Templates: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.V2 {
    public var templates: E2B.Path.V2.Templates { .init(contract: contract) }
}

extension E2B.Path.V2.Templates {
    public func list(teamId: String? = nil, nextToken: String? = nil, limit: Int32? = nil) async throws(E2B.Failure) -> [E2B.Template] {
        try await self.contract.v2.templates.list(E2BContracts.API.V2.Templates.Request.ListQuery(teamId: teamId, nextToken: nextToken, limit: limit)).body
    }

    public func listReply(
        teamId: String? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil
    ) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.V2.Templates.Reply.ListHeaders, [E2B.Template]> {
        try await self.contract.v2.templates.list(E2BContracts.API.V2.Templates.Request.ListQuery(teamId: teamId, nextToken: nextToken, limit: limit))
    }
}
