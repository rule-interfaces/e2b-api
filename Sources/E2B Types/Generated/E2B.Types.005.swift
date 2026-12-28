public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxRecord: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        @Named("sandboxID")
        public var sandboxId: String
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("cpuCount")
        public var cpuCount: Int32
        @Named("memoryMB")
        public var memoryMb: Int32
        @Named("diskSizeMB")
        public var diskSizeMb: Int32
        @Named("retentionExpired")
        public var retentionExpired: Bool
        @Named("eventsRetentionExpired")
        public var eventsRetentionExpired: Bool
        public var alias: String?
        @Named("stoppedAt")
        public var stoppedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domain: String?

        public init(
            templateId: String,
            sandboxId: String,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cpuCount: Int32,
            memoryMb: Int32,
            diskSizeMb: Int32,
            retentionExpired: Bool,
            eventsRetentionExpired: Bool,
            alias: String? = nil,
            stoppedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domain: String? = nil
        ) {
            self.templateId = templateId
            self.sandboxId = sandboxId
            self.startedAt = startedAt
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
            self.diskSizeMb = diskSizeMb
            self.retentionExpired = retentionExpired
            self.eventsRetentionExpired = eventsRetentionExpired
            self.alias = alias
            self.stoppedAt = stoppedAt
            self.domain = domain
        }
    }
}
