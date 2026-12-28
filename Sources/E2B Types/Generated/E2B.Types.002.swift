public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMetric: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("timestampUnix")
        public var timestampUnix: Int64
        @Named("concurrentSandboxes")
        public var concurrentSandboxes: Int32
        @Named("sandboxStartRate")
        public var sandboxStartRate: Double

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, timestampUnix: Int64, concurrentSandboxes: Int32, sandboxStartRate: Double) {
            self.timestamp = timestamp
            self.timestampUnix = timestampUnix
            self.concurrentSandboxes = concurrentSandboxes
            self.sandboxStartRate = sandboxStartRate
        }
    }
}
