public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxLog: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var line: String

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, line: String) {
            self.timestamp = timestamp
            self.line = line
        }
    }
}
