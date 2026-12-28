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
    public struct AdminTemplateLookup: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        public var team: E2B.AdminTemplateTeam
        public var names: [String]
        public var aliases: [E2B.AdminTemplateAlias]
        public var `public`: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("spawnCount")
        public var spawnCount: Int64
        @Named("isSnapshot")
        public var isSnapshot: Bool
        public var builds: [E2B.TemplateBuild]
        @Named("lastSpawnedAt")
        public var lastSpawnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("snapshotSandboxID")
        public var snapshotSandboxId: String?
        @Named("matchedBuildID")
        public var matchedBuildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            templateId: String,
            team: E2B.AdminTemplateTeam,
            names: [String],
            aliases: [E2B.AdminTemplateAlias],
            public: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            spawnCount: Int64,
            isSnapshot: Bool,
            builds: [E2B.TemplateBuild],
            lastSpawnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            snapshotSandboxId: String? = nil,
            matchedBuildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.templateId = templateId
            self.team = team
            self.names = names
            self.aliases = aliases
            self.`public` = `public`
            self.createdAt = createdAt
            self.spawnCount = spawnCount
            self.isSnapshot = isSnapshot
            self.builds = builds
            self.lastSpawnedAt = lastSpawnedAt
            self.snapshotSandboxId = snapshotSandboxId
            self.matchedBuildId = matchedBuildId
        }
    }
}
