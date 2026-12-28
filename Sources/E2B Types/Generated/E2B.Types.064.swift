public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeDetail: Hashable, Sendable, JSON.Coded {
        @Named("clusterID")
        public var clusterId: String
        public var version: String
        public var commit: String
        public var id: String
        @Named("serviceInstanceID")
        public var serviceInstanceId: String
        @Named("machineInfo")
        public var machineInfo: E2B.MachineInfo
        public var status: E2B.NodeDetail.Status
        @Named("statusChangedAt")
        public var statusChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("sandboxCount")
        public var sandboxCount: UInt32
        @Named("maxSandboxes")
        public var maxSandboxes: Int64
        @Named("outstandingWork")
        public var outstandingWork: UInt64
        public var metrics: E2B.NodeMetrics
        @Named("createSuccesses")
        public var createSuccesses: UInt64
        @Named("createFails")
        public var createFails: UInt64
        @Named("statusOwner")
        public var statusOwner: String?
        public var capabilities: [String]?

        public init(
            clusterId: String,
            version: String,
            commit: String,
            id: String,
            serviceInstanceId: String,
            machineInfo: E2B.MachineInfo,
            status: E2B.NodeDetail.Status,
            statusChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sandboxCount: UInt32,
            maxSandboxes: Int64,
            outstandingWork: UInt64,
            metrics: E2B.NodeMetrics,
            createSuccesses: UInt64,
            createFails: UInt64,
            statusOwner: String? = nil,
            capabilities: [String]? = nil
        ) {
            self.clusterId = clusterId
            self.version = version
            self.commit = commit
            self.id = id
            self.serviceInstanceId = serviceInstanceId
            self.machineInfo = machineInfo
            self.status = status
            self.statusChangedAt = statusChangedAt
            self.sandboxCount = sandboxCount
            self.maxSandboxes = maxSandboxes
            self.outstandingWork = outstandingWork
            self.metrics = metrics
            self.createSuccesses = createSuccesses
            self.createFails = createFails
            self.statusOwner = statusOwner
            self.capabilities = capabilities
        }
    }
}

extension E2B.NodeDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "draining": .draining
            case "connecting": .connecting
            case "unhealthy": .unhealthy
            case "standby": .standby
            case "shutting_down": .shuttingDown
            case "not_ready": .notReady
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .draining: "draining"
        case .connecting: "connecting"
        case .unhealthy: "unhealthy"
        case .standby: "standby"
        case .shuttingDown: "shutting_down"
        case .notReady: "not_ready"
        case .other(let value): value
        }
    }
}

extension E2B.NodeDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case draining
        case connecting
        case unhealthy
        case standby
        case shuttingDown
        case notReady
        case other(String)
    }
}
