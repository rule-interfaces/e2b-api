public import E2B_Types

extension E2B.Path {
    public struct VolumecontentStep: Sendable {
        package let contract: E2BContracts.API
        package let volumeId: String
    }
}

extension E2B.Path {
    public func volumecontent(_ volumeId: String) -> E2B.Path.VolumecontentStep { .init(contract: contract, volumeId: volumeId) }
}
