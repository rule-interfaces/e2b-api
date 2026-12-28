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
    public struct TemplateTagAssignment: Hashable, Sendable, JSON.Coded {
        @Named("assignmentId")
        public var assignmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("buildId")
        public var buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("assignedAt")
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("buildCreatedAt")
        public var buildCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("buildFinishedAt")
        public var buildFinishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            assignmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            buildCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            buildFinishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.assignmentId = assignmentId
            self.buildId = buildId
            self.assignedAt = assignedAt
            self.buildCreatedAt = buildCreatedAt
            self.buildFinishedAt = buildFinishedAt
        }
    }
}
