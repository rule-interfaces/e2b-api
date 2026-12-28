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
    public struct TemplateWithBuilds: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        @Named("buildID")
        public var buildId: String
        @Named("cpuCount")
        public var cpuCount: Int32
        @Named("memoryMB")
        public var memoryMb: Int32
        @Named("diskSizeMB")
        public var diskSizeMb: Int32
        public var `public`: Bool
        public var aliases: [String]
        public var names: [String]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("spawnCount")
        public var spawnCount: Int64
        @Named("buildCount")
        public var buildCount: Int32
        @Named("envdVersion")
        public var envdVersion: String
        @Named("buildStatus")
        public var buildStatus: E2B.TemplateWithBuilds.BuildStatus
        public var builds: [E2B.TemplateBuild]
        @Named("maxCpuCount")
        public var maxCpuCount: Int32?
        @Named("maxMemoryMB")
        public var maxMemoryMb: Int32?
        @Named("createdBy")
        public var createdBy: E2B.TemplateWithBuilds.CreatedBy?
        @Named("lastSpawnedAt")
        public var lastSpawnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("isDefault")
        public var isDefault: Bool?
        public var description: String?

        public init(
            templateId: String,
            buildId: String,
            cpuCount: Int32,
            memoryMb: Int32,
            diskSizeMb: Int32,
            public: Bool,
            aliases: [String],
            names: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            spawnCount: Int64,
            buildCount: Int32,
            envdVersion: String,
            buildStatus: E2B.TemplateWithBuilds.BuildStatus,
            builds: [E2B.TemplateBuild],
            maxCpuCount: Int32? = nil,
            maxMemoryMb: Int32? = nil,
            createdBy: E2B.TemplateWithBuilds.CreatedBy? = nil,
            lastSpawnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isDefault: Bool? = nil,
            description: String? = nil
        ) {
            self.templateId = templateId
            self.buildId = buildId
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
            self.diskSizeMb = diskSizeMb
            self.`public` = `public`
            self.aliases = aliases
            self.names = names
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.spawnCount = spawnCount
            self.buildCount = buildCount
            self.envdVersion = envdVersion
            self.buildStatus = buildStatus
            self.builds = builds
            self.maxCpuCount = maxCpuCount
            self.maxMemoryMb = maxMemoryMb
            self.createdBy = createdBy
            self.lastSpawnedAt = lastSpawnedAt
            self.isDefault = isDefault
            self.description = description
        }
    }
}

extension E2B.TemplateWithBuilds.BuildStatus {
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

extension E2B.TemplateWithBuilds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var email: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, email: String? = nil) {
            self.id = id
            self.email = email
        }
    }
}

extension E2B.TemplateWithBuilds {
    public enum BuildStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case waiting
        case ready
        case error
        case other(String)
    }
}
