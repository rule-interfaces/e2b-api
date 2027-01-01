public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake)
    public struct AdminSandboxOverview: Hashable, Sendable, JSON.Coded {
        @Named("sandboxId")
        public var sandboxId: String
        public var team: E2B.AdminSandboxOverviewTeam
        @Named("buildCount")
        public var buildCount: Int64
        @Named("snapshotTemplateId")
        public var snapshotTemplateId: String?
        @Named("lastPause")
        public var lastPause: E2B.AdminSandboxOverview.LastPause?
        @Named("latestBuild")
        public var latestBuild: E2B.AdminSandboxOverview.LatestBuild?

        public init(
            sandboxId: String,
            team: E2B.AdminSandboxOverviewTeam,
            buildCount: Int64,
            snapshotTemplateId: String? = nil,
            lastPause: E2B.AdminSandboxOverview.LastPause? = nil,
            latestBuild: E2B.AdminSandboxOverview.LatestBuild? = nil
        ) {
            self.sandboxId = sandboxId
            self.team = team
            self.buildCount = buildCount
            self.snapshotTemplateId = snapshotTemplateId
            self.lastPause = lastPause
            self.latestBuild = latestBuild
        }
    }
}

extension E2B.AdminSandboxOverview.LastPause.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "memory": .memory
            case "filesystem": .filesystem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .memory: "memory"
        case .filesystem: "filesystem"
        case .other(let value): value
        }
    }
}

extension E2B.AdminSandboxOverview.LastPause.AutoPauseKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "memory": .memory
            case "filesystem": .filesystem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .memory: "memory"
        case .filesystem: "filesystem"
        case .other(let value): value
        }
    }
}

extension E2B.AdminSandboxOverview.LastPause {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case memory
        case filesystem
        case other(String)
    }
}

extension E2B.AdminSandboxOverview.LastPause {
    public enum AutoPauseKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case memory
        case filesystem
        case other(String)
    }
}

extension E2B.AdminSandboxOverview.LatestBuild.StatusGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "ready": .ready
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .ready: "ready"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension E2B.AdminSandboxOverview.LatestBuild {
    public enum StatusGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case ready
        case failed
        case other(String)
    }
}

extension E2B.AdminSandboxOverview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastPause: Hashable, Sendable, JSON.Coded {
        public var kind: E2B.AdminSandboxOverview.LastPause.Kind
        @Named("autoPause")
        public var autoPause: Bool
        @Named("autoPauseKind")
        public var autoPauseKind: E2B.AdminSandboxOverview.LastPause.AutoPauseKind

        public init(kind: E2B.AdminSandboxOverview.LastPause.Kind, autoPause: Bool, autoPauseKind: E2B.AdminSandboxOverview.LastPause.AutoPauseKind) {
            self.kind = kind
            self.autoPause = autoPause
            self.autoPauseKind = autoPauseKind
        }
    }
}

extension E2B.AdminSandboxOverview {
    @Coded(keys: .snake)
    public struct LatestBuild: Hashable, Sendable, JSON.Coded {
        @Named("buildId")
        public var buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("templateId")
        public var templateId: String
        public var tag: String
        public var status: String
        @Named("assignedAt")
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("isCurrent")
        public var isCurrent: Bool
        public var restorable: Bool
        @Named("statusGroup")
        public var statusGroup: E2B.AdminSandboxOverview.LatestBuild.StatusGroup?
        @Named("clusterNodeId")
        public var clusterNodeId: String?

        public init(
            buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            templateId: String,
            tag: String,
            status: String,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isCurrent: Bool,
            restorable: Bool,
            statusGroup: E2B.AdminSandboxOverview.LatestBuild.StatusGroup? = nil,
            clusterNodeId: String? = nil
        ) {
            self.buildId = buildId
            self.templateId = templateId
            self.tag = tag
            self.status = status
            self.assignedAt = assignedAt
            self.isCurrent = isCurrent
            self.restorable = restorable
            self.statusGroup = statusGroup
            self.clusterNodeId = clusterNodeId
        }
    }
}
