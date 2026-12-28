import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateBuildInfo: Hashable, Sendable, JSON.Coded {
        public var logs: [String]
        @Named("logEntries")
        public var logEntries: [E2B.BuildLogEntry]
        @Named("templateID")
        public var templateId: String
        @Named("buildID")
        public var buildId: String
        public var status: E2B.TemplateBuildInfo.Status
        public var reason: E2B.BuildStatusReason?

        public init(logs: [String], logEntries: [E2B.BuildLogEntry], templateId: String, buildId: String, status: E2B.TemplateBuildInfo.Status, reason: E2B.BuildStatusReason? = nil) {
            self.logs = logs
            self.logEntries = logEntries
            self.templateId = templateId
            self.buildId = buildId
            self.status = status
            self.reason = reason
        }
    }
}

extension E2B.TemplateBuildInfo.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "building": .building
            case "waiting": .waiting
            case "ready": .ready
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .building: "building"
        case .waiting: "waiting"
        case .ready: "ready"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension E2B.TemplateBuildInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case waiting
        case ready
        case error
        case other(String)
    }
}
