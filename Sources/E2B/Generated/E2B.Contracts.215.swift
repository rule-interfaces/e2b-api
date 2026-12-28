public import E2B_Types

extension E2B.Path.Template {
    public struct File: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
        package let hash: String
    }
}

extension E2B.Path.Template {
    public func file(_ hash: String) -> E2B.Path.Template.File { .init(contract: contract, templateId: templateId, hash: hash) }
}

extension E2B.Path.Template.File {
    public func get() async throws(E2B.Failure) -> E2B.TemplateBuildFileUpload { try await self.contract.templates.files.get(templateId: self.templateId, hash: self.hash) }
}
