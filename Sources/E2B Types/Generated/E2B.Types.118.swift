import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiskMetrics: Hashable, Sendable, JSON.Coded {
        @Named("mountPoint")
        public var mountPoint: String
        public var device: String
        @Named("filesystemType")
        public var filesystemType: String
        @Named("usedBytes")
        public var usedBytes: UInt64
        @Named("totalBytes")
        public var totalBytes: UInt64

        public init(mountPoint: String, device: String, filesystemType: String, usedBytes: UInt64, totalBytes: UInt64) {
            self.mountPoint = mountPoint
            self.device = device
            self.filesystemType = filesystemType
            self.usedBytes = usedBytes
            self.totalBytes = totalBytes
        }
    }
}
