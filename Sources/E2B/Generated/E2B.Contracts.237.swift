public import Byte
public import E2B_Types

extension E2B.Path.VolumecontentStep {
    public struct File: Sendable {
        package let contract: E2BContracts.API
        package let volumeId: String
    }
}

extension E2B.Path.VolumecontentStep {
    public var file: E2B.Path.VolumecontentStep.File { .init(contract: contract, volumeId: volumeId) }
}

extension E2B.Path.VolumecontentStep.File {
    public func get(path: String) async throws(E2B.Failure) -> [Byte] {
        try await self.contract.volumecontent.file.get(volumeId: self.volumeId, E2BContracts.API.Volumecontent.File.Request.GetQuery(path: path))
    }

    public func replace(_ query: E2BContracts.API.Volumecontent.File.Request.ReplaceQuery, _ request: [Byte]) async throws(E2B.Failure) -> E2B.VolumeEntryStat {
        try await self.contract.volumecontent.file.replace(volumeId: self.volumeId, query, request)
    }
}
