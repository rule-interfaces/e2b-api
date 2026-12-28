public import E2B_Types

extension E2B.Path {
    public struct DefaultTemplates: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var defaultTemplates: E2B.Path.DefaultTemplates { .init(contract: contract) }
}

extension E2B.Path.DefaultTemplates {
    public func list() async throws(E2B.Failure) -> [E2B.Template] { try await self.contract.defaultTemplates.list() }
}
