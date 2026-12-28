public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedTemplateTags: Hashable, Sendable, JSON.Coded {
        public var tags: [String]
        @Named("buildID")
        public var buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(tags: [String], buildId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.tags = tags
            self.buildId = buildId
        }
    }
}
