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
    public func start(
        fromImage: String? = nil,
        fromTemplate: String? = nil,
        fromImageRegistry: E2B.FromImageRegistry? = nil,
        force: Bool? = nil,
        steps: [E2B.TemplateStep]? = nil,
        startCmd: String? = nil,
        readyCmd: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(E2B.Failure) {
        try await self.contract.v2.templates.builds.start(
            templateId: self.templateId,
            buildId: self.buildId,
            E2BContracts.API.V2.Templates.Builds.Request.StartHeaders(idempotencyKey: idempotencyKey),
            E2BContracts.API.V2.Templates.Builds.Request.Start(
                fromImage: fromImage,
                fromTemplate: fromTemplate,
                fromImageRegistry: fromImageRegistry,
                force: force,
                steps: steps,
                startCmd: startCmd,
                readyCmd: readyCmd
            )
        )
    }
}
