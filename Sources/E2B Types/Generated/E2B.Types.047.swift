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
    public struct TemplateV2: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        public var names: [String]
        public var `public`: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("spawnCount")
        public var spawnCount: Int64
        @Named("buildCount")
        public var buildCount: Int32
        @Named("isDefault")
        public var isDefault: Bool
        @Named("buildStatus")
        public var buildStatus: E2B.TemplateV2.BuildStatus
        @Named("createdBy")
        public var createdBy: E2B.TemplateV2.CreatedBy?
        @Named("lastSpawnedAt")
        public var lastSpawnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("defaultBuild")
        public var defaultBuild: E2B.TemplateBuild?

        public init(
            templateId: String,
            names: [String],
            public: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            spawnCount: Int64,
            buildCount: Int32,
            isDefault: Bool,
            buildStatus: E2B.TemplateV2.BuildStatus,
            createdBy: E2B.TemplateV2.CreatedBy? = nil,
            lastSpawnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            defaultBuild: E2B.TemplateBuild? = nil
        ) {
            self.templateId = templateId
            self.names = names
            self.`public` = `public`
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.spawnCount = spawnCount
            self.buildCount = buildCount
            self.isDefault = isDefault
            self.buildStatus = buildStatus
            self.createdBy = createdBy
            self.lastSpawnedAt = lastSpawnedAt
            self.description = description
            self.defaultBuild = defaultBuild
        }
    }
}

extension E2B.TemplateV2.BuildStatus {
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

extension E2B.TemplateV2 {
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

extension E2B.TemplateV2 {
    public enum BuildStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case waiting
        case ready
        case error
        case other(String)
    }
}
