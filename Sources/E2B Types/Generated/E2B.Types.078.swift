import Coder_Macros
public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDeliveryStats: Hashable, Sendable, JSON.Coded {
        public var buckets: [E2B.WebhookDeliveryStatsBucket]
        public var total: Int64
        public var failed: Int64
        @Named("durationMs")
        public var durationMs: E2B.WebhookDeliveryDurationStats

        public init(buckets: [E2B.WebhookDeliveryStatsBucket], total: Int64, failed: Int64, durationMs: E2B.WebhookDeliveryDurationStats) {
            self.buckets = buckets
            self.total = total
            self.failed = failed
            self.durationMs = durationMs
        }
    }
}
