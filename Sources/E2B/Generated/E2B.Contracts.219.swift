public import E2B_Types

extension E2B.Path.Template {
    public struct Tag: Sendable {
        package let contract: E2BContracts.API
        package let templateId: String
        package let tag: String
    }
}

extension E2B.Path.Template {
    public func tag(_ tag: String) -> E2B.Path.Template.Tag { .init(contract: contract, templateId: templateId, tag: tag) }
}
