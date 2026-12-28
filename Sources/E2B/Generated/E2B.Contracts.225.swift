public import E2B_Types

extension E2B.Path {
    public struct Secret: Sendable {
        package let contract: E2BContracts.API
        package let secretId: String
    }
}

extension E2B.Path {
    public func secret(_ secretId: String) -> E2B.Path.Secret { .init(contract: contract, secretId: secretId) }
}

extension E2B.Path.Secret {
    public func get(includePlaceholder: Bool? = nil) async throws(E2B.Failure) -> E2B.Secret {
        try await self.contract.secrets.get(secretId: self.secretId, E2BContracts.API.Secrets.Request.GetQuery(includePlaceholder: includePlaceholder))
    }

    public func update(value: String, metadata: [String: String]? = nil) async throws(E2B.Failure) -> E2B.Secret {
        try await self.contract.secrets.update(secretId: self.secretId, E2BContracts.API.Secrets.Request.Update(value: value, metadata: metadata))
    }

    public func delete() async throws(E2B.Failure) { try await self.contract.secrets.delete(secretId: self.secretId) }
}
