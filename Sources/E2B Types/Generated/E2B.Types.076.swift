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
    public struct SandboxEvent: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var version: String
        public var type: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("sandboxId")
        public var sandboxId: String
        @Named("sandboxExecutionId")
        public var sandboxExecutionId: String
        @Named("sandboxTemplateId")
        public var sandboxTemplateId: String
        @Named("sandboxBuildId")
        public var sandboxBuildId: String
        @Named("sandboxTeamId")
        public var sandboxTeamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventCategory")
        public var eventCategory: String?
        @Named("eventLabel")
        public var eventLabel: String?
        @Named("eventData")
        public var eventData: JSON?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            version: String,
            type: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sandboxId: String,
            sandboxExecutionId: String,
            sandboxTemplateId: String,
            sandboxBuildId: String,
            sandboxTeamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventCategory: String? = nil,
            eventLabel: String? = nil,
            eventData: JSON? = nil
        ) {
            self.id = id
            self.version = version
            self.type = type
            self.timestamp = timestamp
            self.sandboxId = sandboxId
            self.sandboxExecutionId = sandboxExecutionId
            self.sandboxTemplateId = sandboxTemplateId
            self.sandboxBuildId = sandboxBuildId
            self.sandboxTeamId = sandboxTeamId
            self.eventCategory = eventCategory
            self.eventLabel = eventLabel
            self.eventData = eventData
        }
    }
}
