public import E2B_Types

extension E2B.Path.VolumecontentStep {
    public struct Path: Sendable {
        package let contract: E2BContracts.API
        package let volumeId: String
    }
}

extension E2B.Path.VolumecontentStep {
    public var path: E2B.Path.VolumecontentStep.Path { .init(contract: contract, volumeId: volumeId) }
}

extension E2B.Path.VolumecontentStep.Path {
    public func get(path: String) async throws(E2B.Failure) -> E2B.VolumeEntryStat {
        try await self.contract.volumecontent.path.get(volumeId: self.volumeId, E2BContracts.API.Volumecontent.Path.Request.GetQuery(path: path))
    }

    public func update(path: String, uid: UInt32? = nil, gid: UInt32? = nil, mode: UInt32? = nil) async throws(E2B.Failure) -> E2B.VolumeEntryStat {
        try await self.contract.volumecontent.path.update(
            volumeId: self.volumeId,
            E2BContracts.API.Volumecontent.Path.Request.UpdateQuery(path: path),
            E2BContracts.API.Volumecontent.Path.Request.Update(uid: uid, gid: gid, mode: mode)
        )
    }

    public func delete(path: String) async throws(E2B.Failure) {
        try await self.contract.volumecontent.path.delete(volumeId: self.volumeId, E2BContracts.API.Volumecontent.Path.Request.DeleteQuery(path: path))
    }
}
