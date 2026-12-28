public import E2B_Types

extension E2B.Path.V2.Template {
    public struct Builds: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
    }
}

extension E2B.Path.V2.Template {
    public var builds: E2B.Path.V2.Template.Builds { .init(contract: contract, templateId: templateId) }
}
