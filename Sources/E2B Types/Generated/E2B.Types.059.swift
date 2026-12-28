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
    public struct TemplateTag: Hashable, Sendable, JSON.Coded {
        public var tag: String
        @Named("buildID")
        public var buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(tag: String, buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.tag = tag
            self.buildId = buildId
            self.createdAt = createdAt
        }
    }
}
