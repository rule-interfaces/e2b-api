public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListedSandbox: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        @Named("sandboxID")
        public var sandboxId: String
        @Named("clientID")
        public var clientId: String
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endAt")
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("cpuCount")
        public var cpuCount: Int32
        @Named("memoryMB")
        public var memoryMb: Int32
        @Named("diskSizeMB")
        public var diskSizeMb: Int32
        public var state: E2B.ListedSandbox.State
        @Named("envdVersion")
        public var envdVersion: String
        public var alias: String?
        public var metadata: JSON?
        @Named("envdUnresponsiveAtPause")
        public var envdUnresponsiveAtPause: Bool?
        @Named("pausedRetentionSeconds")
        public var pausedRetentionSeconds: Int64?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("volumeMounts")
        public var volumeMounts: [E2B.SandboxVolumeMount]?

        public init(
            templateId: String,
            sandboxId: String,
            clientId: String,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cpuCount: Int32,
            memoryMb: Int32,
            diskSizeMb: Int32,
            state: E2B.ListedSandbox.State,
            envdVersion: String,
            alias: String? = nil,
            metadata: JSON? = nil,
            envdUnresponsiveAtPause: Bool? = nil,
            pausedRetentionSeconds: Int64? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            volumeMounts: [E2B.SandboxVolumeMount]? = nil
        ) {
            self.templateId = templateId
            self.sandboxId = sandboxId
            self.clientId = clientId
            self.startedAt = startedAt
            self.endAt = endAt
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
            self.diskSizeMb = diskSizeMb
            self.state = state
            self.envdVersion = envdVersion
            self.alias = alias
            self.metadata = metadata
            self.envdUnresponsiveAtPause = envdUnresponsiveAtPause
            self.pausedRetentionSeconds = pausedRetentionSeconds
            self.expiresAt = expiresAt
            self.volumeMounts = volumeMounts
        }
    }
}

extension E2B.ListedSandbox.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension E2B.ListedSandbox {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case paused
        case other(String)
    }
}
