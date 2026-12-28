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
    public struct AdminSandboxBuildRestoreResult: Hashable, Sendable, JSON.Coded {
        @Named("sandboxID")
        public var sandboxId: String
        @Named("templateID")
        public var templateId: String
        @Named("buildID")
        public var buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("assignedAt")
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("previousBuildID")
        public var previousBuildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            sandboxId: String,
            templateId: String,
            buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            previousBuildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.sandboxId = sandboxId
            self.templateId = templateId
            self.buildId = buildId
            self.assignedAt = assignedAt
            self.previousBuildId = previousBuildId
        }
    }
}
