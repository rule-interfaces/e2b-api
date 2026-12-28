import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeMetrics: Hashable, Sendable, JSON.Coded {
        @Named("allocatedCPU")
        public var allocatedCpu: UInt32
        @Named("cpuPercent")
        public var cpuPercent: UInt32
        @Named("cpuCount")
        public var cpuCount: UInt32
        @Named("allocatedMemoryBytes")
        public var allocatedMemoryBytes: UInt64
        @Named("memoryUsedBytes")
        public var memoryUsedBytes: UInt64
        @Named("memoryTotalBytes")
        public var memoryTotalBytes: UInt64
        @Named("hugePagesTotal")
        public var hugePagesTotal: UInt64
        @Named("hugePagesUsed")
        public var hugePagesUsed: UInt64
        @Named("hugePagesReserved")
        public var hugePagesReserved: UInt64
        @Named("hugePageSizeBytes")
        public var hugePageSizeBytes: UInt64
        public var disks: [E2B.DiskMetrics]

        public init(
            allocatedCpu: UInt32,
            cpuPercent: UInt32,
            cpuCount: UInt32,
            allocatedMemoryBytes: UInt64,
            memoryUsedBytes: UInt64,
            memoryTotalBytes: UInt64,
            hugePagesTotal: UInt64,
            hugePagesUsed: UInt64,
            hugePagesReserved: UInt64,
            hugePageSizeBytes: UInt64,
            disks: [E2B.DiskMetrics]
        ) {
            self.allocatedCpu = allocatedCpu
            self.cpuPercent = cpuPercent
            self.cpuCount = cpuCount
            self.allocatedMemoryBytes = allocatedMemoryBytes
            self.memoryUsedBytes = memoryUsedBytes
            self.memoryTotalBytes = memoryTotalBytes
            self.hugePagesTotal = hugePagesTotal
            self.hugePagesUsed = hugePagesUsed
            self.hugePagesReserved = hugePagesReserved
            self.hugePageSizeBytes = hugePageSizeBytes
            self.disks = disks
        }
    }
}
