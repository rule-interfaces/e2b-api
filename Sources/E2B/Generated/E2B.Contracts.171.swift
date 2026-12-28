public import E2B_Types

extension E2B.Path.Templates {
    public struct Tags: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Templates {
    public var tags: E2B.Path.Templates.Tags { .init(contract: contract) }
}

extension E2B.Path.Templates.Tags {
    public func create(
        _ headers: E2BContracts.API.Templates.Tags.Request.CreateHeaders,
        _ request: E2BContracts.API.Templates.Tags.Request.Create
    ) async throws(E2B.Failure) -> E2B.AssignedTemplateTags {
        try await self.contract.templates.tags.create(headers, request)
    }

    public func delete(name: String, tags: [String]) async throws(E2B.Failure) {
        try await self.contract.templates.tags.delete(E2BContracts.API.Templates.Tags.Request.Delete(name: name, tags: tags))
    }
}
