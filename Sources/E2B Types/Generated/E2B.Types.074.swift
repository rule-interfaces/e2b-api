public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RigError: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var code: String
        public var message: String
        public var instance: String?
        public var action: String?

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, code: String, message: String, instance: String? = nil, action: String? = nil) {
            self.timestamp = timestamp
            self.code = code
            self.message = message
            self.instance = instance
            self.action = action
        }
    }
}
