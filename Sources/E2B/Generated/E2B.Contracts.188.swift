public import E2B_Types

extension E2B.Path {
    public struct ApiKeys: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var apiKeys: E2B.Path.ApiKeys { .init(contract: contract) }
}

extension E2B.Path.ApiKeys {
    public func list() async throws(E2B.Failure) -> [E2B.TeamAPIKey] { try await self.contract.apiKeys.list() }

    public func create(name: String) async throws(E2B.Failure) -> E2B.CreatedTeamAPIKey { try await self.contract.apiKeys.create(E2BContracts.API.ApiKeys.Request.Create(name: name)) }
}
