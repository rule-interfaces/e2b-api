public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RigInstance: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var transitioning: Bool
        public var terminating: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String, transitioning: Bool, terminating: Bool, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.transitioning = transitioning
            self.terminating = terminating
            self.createdAt = createdAt
        }
    }
}
