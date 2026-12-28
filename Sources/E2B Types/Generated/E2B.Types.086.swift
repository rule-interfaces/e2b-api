public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSandboxBuild: Hashable, Sendable, JSON.Coded {
        @Named("buildID")
        public var buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("templateID")
        public var templateId: String
        public var tag: String
        public var status: String
        @Named("statusGroup")
        public var statusGroup: E2B.AdminSandboxBuild.StatusGroup
        @Named("assignedAt")
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("isCurrent")
        public var isCurrent: Bool
        public var restorable: Bool
        @Named("clusterNodeID")
        public var clusterNodeId: String?

        public init(
            buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            templateId: String,
            tag: String,
            status: String,
            statusGroup: E2B.AdminSandboxBuild.StatusGroup,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isCurrent: Bool,
            restorable: Bool,
            clusterNodeId: String? = nil
        ) {
            self.buildId = buildId
            self.templateId = templateId
            self.tag = tag
            self.status = status
            self.statusGroup = statusGroup
            self.assignedAt = assignedAt
            self.isCurrent = isCurrent
            self.restorable = restorable
            self.clusterNodeId = clusterNodeId
        }
    }
}

extension E2B.AdminSandboxBuild.StatusGroup {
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

extension E2B.AdminSandboxBuild {
    public enum StatusGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case ready
        case failed
        case other(String)
    }
}
