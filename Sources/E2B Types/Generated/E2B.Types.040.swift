public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxDetail: Hashable, Sendable, JSON.Coded {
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
        @Named("envdVersion")
        public var envdVersion: String
        @Named("cpuCount")
        public var cpuCount: Int32
        @Named("memoryMB")
        public var memoryMb: Int32
        @Named("diskSizeMB")
        public var diskSizeMb: Int32
        public var state: E2B.SandboxDetail.State
        public var alias: String?
        @Named("envdUnresponsiveAtPause")
        public var envdUnresponsiveAtPause: Bool?
        @Named("envdAccessToken")
        public var envdAccessToken: String?
        @Named("allowInternetAccess")
        public var allowInternetAccess: Bool?
        public var domain: String?
        @Named("maxCpuCount")
        public var maxCpuCount: Int32?
        @Named("maxMemoryMB")
        public var maxMemoryMb: Int32?
        public var metadata: JSON?
        public var network: E2B.SandboxNetworkConfig?
        public var lifecycle: E2B.SandboxLifecycle?
        @Named("pauseMode")
        public var pauseMode: E2B.SandboxDetail.PauseMode?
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
            envdVersion: String,
            cpuCount: Int32,
            memoryMb: Int32,
            diskSizeMb: Int32,
            state: E2B.SandboxDetail.State,
            alias: String? = nil,
            envdUnresponsiveAtPause: Bool? = nil,
            envdAccessToken: String? = nil,
            allowInternetAccess: Bool? = nil,
            domain: String? = nil,
            maxCpuCount: Int32? = nil,
            maxMemoryMb: Int32? = nil,
            metadata: JSON? = nil,
            network: E2B.SandboxNetworkConfig? = nil,
            lifecycle: E2B.SandboxLifecycle? = nil,
            pauseMode: E2B.SandboxDetail.PauseMode? = nil,
            pausedRetentionSeconds: Int64? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            volumeMounts: [E2B.SandboxVolumeMount]? = nil
        ) {
            self.templateId = templateId
            self.sandboxId = sandboxId
            self.clientId = clientId
            self.startedAt = startedAt
            self.endAt = endAt
            self.envdVersion = envdVersion
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
            self.diskSizeMb = diskSizeMb
            self.state = state
            self.alias = alias
            self.envdUnresponsiveAtPause = envdUnresponsiveAtPause
            self.envdAccessToken = envdAccessToken
            self.allowInternetAccess = allowInternetAccess
            self.domain = domain
            self.maxCpuCount = maxCpuCount
            self.maxMemoryMb = maxMemoryMb
            self.metadata = metadata
            self.network = network
            self.lifecycle = lifecycle
            self.pauseMode = pauseMode
            self.pausedRetentionSeconds = pausedRetentionSeconds
            self.expiresAt = expiresAt
            self.volumeMounts = volumeMounts
        }
    }
}

extension E2B.SandboxDetail.State {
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

extension E2B.SandboxDetail.PauseMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "filesystem": .filesystem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .filesystem: "filesystem"
        case .other(let value): value
        }
    }
}

extension E2B.SandboxDetail {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case paused
        case other(String)
    }
}

extension E2B.SandboxDetail {
    public enum PauseMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case filesystem
        case other(String)
    }
}
