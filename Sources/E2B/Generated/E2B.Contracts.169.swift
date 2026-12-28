public import E2B_Types

extension E2B.Path.V3 {
    public struct Templates: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.V3 {
    public var templates: E2B.Path.V3.Templates { .init(contract: contract) }
}

extension E2B.Path.V3.Templates {
    public func create(
        _ headers: E2BContracts.API.V3.Templates.Request.CreateHeaders,
        _ request: E2BContracts.API.V3.Templates.Request.Create
    ) async throws(E2B.Failure) -> E2B.TemplateRequestResponseV3 {
        try await self.contract.v3.templates.create(headers, request)
    }
}
