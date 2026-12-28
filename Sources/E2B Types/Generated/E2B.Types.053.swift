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
    public struct TemplateBuildWithTags: Hashable, Sendable, JSON.Coded {
        @Named("buildID")
        public var buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: E2B.TemplateBuildWithTags.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("cpuCount")
        public var cpuCount: Int32
        @Named("memoryMB")
        public var memoryMb: Int32
        public var tags: [String]
        @Named("finishedAt")
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("maxCpuCount")
        public var maxCpuCount: Int32?
        @Named("maxMemoryMB")
        public var maxMemoryMb: Int32?
        @Named("diskSizeMB")
        public var diskSizeMb: Int32?
        @Named("envdVersion")
        public var envdVersion: String?

        public init(
            buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: E2B.TemplateBuildWithTags.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cpuCount: Int32,
            memoryMb: Int32,
            tags: [String],
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxCpuCount: Int32? = nil,
            maxMemoryMb: Int32? = nil,
            diskSizeMb: Int32? = nil,
            envdVersion: String? = nil
        ) {
            self.buildId = buildId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
            self.tags = tags
            self.finishedAt = finishedAt
            self.maxCpuCount = maxCpuCount
            self.maxMemoryMb = maxMemoryMb
            self.diskSizeMb = diskSizeMb
            self.envdVersion = envdVersion
        }
    }
}

extension E2B.TemplateBuildWithTags.Status {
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

extension E2B.TemplateBuildWithTags {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case waiting
        case ready
        case error
        case other(String)
    }
}
