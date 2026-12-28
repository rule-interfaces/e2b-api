public import E2B_Types

extension E2B.Path.V2.Template {
    public struct Build: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
        package let buildId: String
    }
}

extension E2B.Path.V2.Template {
    public func build(_ buildId: String) -> E2B.Path.V2.Template.Build { .init(contract: contract, templateId: templateId, buildId: buildId) }
}

extension E2B.Path.V2.Template.Build {
    public func start(_ headers: E2BContracts.API.V2.Templates.Builds.Request.StartHeaders, _ request: E2BContracts.API.V2.Templates.Builds.Request.Start) async throws(E2B.Failure) {
        try await self.contract.v2.templates.builds.start(templateId: self.templateId, buildId: self.buildId, headers, request)
    }
}
