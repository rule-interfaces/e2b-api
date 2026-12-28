public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDeliveryStatsBucket: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var total: Int64
        public var failed: Int64
        @Named("durationMs")
        public var durationMs: E2B.WebhookDeliveryDurationStats

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, total: Int64, failed: Int64, durationMs: E2B.WebhookDeliveryDurationStats) {
            self.timestamp = timestamp
            self.total = total
            self.failed = failed
            self.durationMs = durationMs
        }
    }
}
