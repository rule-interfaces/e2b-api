public import E2B_Types

extension E2B.Path.Template {
    public struct Build: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
        package let buildId: String
    }
}

extension E2B.Path.Template {
    public func build(_ buildId: String) -> E2B.Path.Template.Build { .init(contract: contract, templateId: templateId, buildId: buildId) }
}
