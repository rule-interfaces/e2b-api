public import E2B_Types
public import HTTP
public import HTTP_Router_Reply

extension E2B.Path {
    public struct Secrets: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var secrets: E2B.Path.Secrets { .init(contract: contract) }
}

extension E2B.Path.Secrets {
    public func list(nextToken: String? = nil, limit: Int32? = nil) async throws(E2B.Failure) -> [E2B.Secret] {
        try await self.contract.secrets.list(E2BContracts.API.Secrets.Request.ListQuery(nextToken: nextToken, limit: limit)).body
    }

    public func create(name: String, value: String, metadata: [String: String]? = nil, randomizedPlaceholder: Bool? = nil, idempotencyKey: String? = nil) async throws(E2B.Failure) -> E2B.Secret {
        try await self.contract.secrets.create(
            E2BContracts.API.Secrets.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            E2BContracts.API.Secrets.Request.Create(name: name, value: value, metadata: metadata, randomizedPlaceholder: randomizedPlaceholder)
        )
    }

    public func listReply(nextToken: String? = nil, limit: Int32? = nil) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.Secrets.Reply.ListHeaders, [E2B.Secret]> {
        try await self.contract.secrets.list(E2BContracts.API.Secrets.Request.ListQuery(nextToken: nextToken, limit: limit))
    }
}
