public import E2B_Types

extension E2B.Path.Template {
    public struct Files: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path.Template {
    public var files: E2B.Path.Template.Files { .init(contract: contract, templateId: templateId) }
}
