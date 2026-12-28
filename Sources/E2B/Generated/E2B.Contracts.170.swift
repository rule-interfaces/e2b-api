public import E2B_Types

extension E2B.Path {
    public struct Templates: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var templates: E2B.Path.Templates { .init(contract: contract) }
}

extension E2B.Path.Templates {
    public func list(teamId: String? = nil) async throws(E2B.Failure) -> [E2B.Template] { try await self.contract.templates.list(E2BContracts.API.Templates.Request.ListQuery(teamId: teamId)) }
}
