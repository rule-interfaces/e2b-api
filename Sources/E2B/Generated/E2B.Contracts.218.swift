public import E2B_Types

extension E2B.Path.Template.Build {
    public struct Logs: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
        package let buildId: String
    }
}

extension E2B.Path.Template.Build {
    public var logs: E2B.Path.Template.Build.Logs { .init(contract: contract, templateId: templateId, buildId: buildId) }
}

extension E2B.Path.Template.Build.Logs {
    public func get(
        cursor: Int64? = nil,
        limit: Int32? = nil,
        direction: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Direction? = nil,
        level: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Level? = nil,
        source: E2BContracts.API.Templates.Builds.Logs.Request.GetQuery.Source? = nil
    ) async throws(E2B.Failure) -> E2B.TemplateBuildLogsResponse {
        try await self.contract.templates.builds.logs.get(
            templateId: self.templateId,
            buildId: self.buildId,
            E2BContracts.API.Templates.Builds.Logs.Request.GetQuery(cursor: cursor, limit: limit, direction: direction, level: level, source: source)
        )
    }
}
