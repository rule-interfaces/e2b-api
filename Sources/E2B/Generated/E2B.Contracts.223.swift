public import E2B_Types

extension E2B.Path {
    public struct ApiKey: Sendable {
        package let contract: E2BContracts.API
        package let apiKeyId: String
    }
}

extension E2B.Path {
    public func apiKey(_ apiKeyId: String) -> E2B.Path.ApiKey { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension E2B.Path.ApiKey {
    public func update(name: String) async throws(E2B.Failure) { try await self.contract.apiKeys.update(apiKeyId: self.apiKeyId, E2BContracts.API.ApiKeys.Request.Update(name: name)) }

    public func delete() async throws(E2B.Failure) { try await self.contract.apiKeys.delete(apiKeyId: self.apiKeyId) }
}
