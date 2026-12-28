public import E2B_Types

extension E2B.Path.VolumecontentStep {
    public struct Dir: Sendable {
        package let contract: E2BContracts.API
        package let volumeId: String
    }
}

extension E2B.Path.VolumecontentStep {
    public var dir: E2B.Path.VolumecontentStep.Dir { .init(contract: contract, volumeId: volumeId) }
}

extension E2B.Path.VolumecontentStep.Dir {
    public func list(path: String, depth: UInt32? = nil) async throws(E2B.Failure) -> [E2B.VolumeEntryStat] {
        try await self.contract.volumecontent.dir.list(volumeId: self.volumeId, E2BContracts.API.Volumecontent.Dir.Request.ListQuery(path: path, depth: depth))
    }

    public func create(path: String, uid: UInt32? = nil, gid: UInt32? = nil, mode: UInt32? = nil, force: Bool? = nil) async throws(E2B.Failure) -> E2B.VolumeEntryStat {
        try await self.contract.volumecontent.dir.create(volumeId: self.volumeId, E2BContracts.API.Volumecontent.Dir.Request.CreateQuery(path: path, uid: uid, gid: gid, mode: mode, force: force))
    }
}
