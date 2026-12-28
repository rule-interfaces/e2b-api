public import E2B_Types

extension E2B.Path.Template.Build {
    public struct Status: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
        package let buildId: String
    }
}

extension E2B.Path.Template.Build {
    public var status: E2B.Path.Template.Build.Status { .init(contract: contract, templateId: templateId, buildId: buildId) }
}

extension E2B.Path.Template.Build.Status {
    public func get(logsOffset: Int32? = nil, limit: Int32? = nil, level: E2BContracts.API.Templates.Builds.Status.Request.GetQuery.Level? = nil) async throws(E2B.Failure) -> E2B.TemplateBuildInfo {
        try await self.contract.templates.builds.status.get(
            templateId: self.templateId,
            buildId: self.buildId,
            E2BContracts.API.Templates.Builds.Status.Request.GetQuery(logsOffset: logsOffset, limit: limit, level: level)
        )
    }
}
