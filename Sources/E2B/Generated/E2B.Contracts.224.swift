public import E2B_Types

extension E2B.Path {
    public struct Volume: Sendable {
        package let contract: E2BContracts.API
        package let volumeId: String
    }
}

extension E2B.Path {
    public func volume(_ volumeId: String) -> E2B.Path.Volume { .init(contract: contract, volumeId: volumeId) }
}

extension E2B.Path.Volume {
    public func get() async throws(E2B.Failure) -> E2B.VolumeAndToken { try await self.contract.volumes.get(volumeId: self.volumeId) }

    public func delete() async throws(E2B.Failure) { try await self.contract.volumes.delete(volumeId: self.volumeId) }
}
