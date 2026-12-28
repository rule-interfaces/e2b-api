public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxMetric: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("timestampUnix")
        public var timestampUnix: Int64
        @Named("cpuCount")
        public var cpuCount: Int32
        @Named("cpuUsedPct")
        public var cpuUsedPct: Double
        @Named("memUsed")
        public var memUsed: Int64
        @Named("memTotal")
        public var memTotal: Int64
        @Named("memCache")
        public var memCache: Int64
        @Named("diskUsed")
        public var diskUsed: Int64
        @Named("diskTotal")
        public var diskTotal: Int64

        public init(
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            timestampUnix: Int64,
            cpuCount: Int32,
            cpuUsedPct: Double,
            memUsed: Int64,
            memTotal: Int64,
            memCache: Int64,
            diskUsed: Int64,
            diskTotal: Int64
        ) {
            self.timestamp = timestamp
            self.timestampUnix = timestampUnix
            self.cpuCount = cpuCount
            self.cpuUsedPct = cpuUsedPct
            self.memUsed = memUsed
            self.memTotal = memTotal
            self.memCache = memCache
            self.diskUsed = diskUsed
            self.diskTotal = diskTotal
        }
    }
}
