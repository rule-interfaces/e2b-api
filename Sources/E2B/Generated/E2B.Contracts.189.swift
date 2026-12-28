public import E2B_Types

extension E2B.Path {
    public struct Volumes: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var volumes: E2B.Path.Volumes { .init(contract: contract) }
}

extension E2B.Path.Volumes {
    public func list() async throws(E2B.Failure) -> [E2B.Volume] { try await self.contract.volumes.list() }

    public func create(name: String) async throws(E2B.Failure) -> E2B.VolumeAndToken { try await self.contract.volumes.create(E2BContracts.API.Volumes.Request.Create(name: name)) }
}
