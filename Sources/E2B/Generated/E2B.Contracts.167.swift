public import E2B_Types
public import HTTP
public import HTTP_Router_Reply

extension E2B.Path {
    public struct Snapshots: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var snapshots: E2B.Path.Snapshots { .init(contract: contract) }
}

extension E2B.Path.Snapshots {
    public func list(sandboxId: String? = nil, name: String? = nil, limit: Int32? = nil, nextToken: String? = nil) async throws(E2B.Failure) -> [E2B.SnapshotInfo] {
        try await self.contract.snapshots.list(E2BContracts.API.Snapshots.Request.ListQuery(sandboxId: sandboxId, name: name, limit: limit, nextToken: nextToken)).body
    }

    public func listReply(
        sandboxId: String? = nil,
        name: String? = nil,
        limit: Int32? = nil,
        nextToken: String? = nil
    ) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.Snapshots.Reply.ListHeaders, [E2B.SnapshotInfo]> {
        try await self.contract.snapshots.list(E2BContracts.API.Snapshots.Request.ListQuery(sandboxId: sandboxId, name: name, limit: limit, nextToken: nextToken))
    }
}
