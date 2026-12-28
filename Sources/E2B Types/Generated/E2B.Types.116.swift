public import JSON
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDeliveryDurationStats: Hashable, Sendable, JSON.Coded {
        public var minimum: Double
        public var average: Double
        public var maximum: Double

        public init(minimum: Double, average: Double, maximum: Double) {
            self.minimum = minimum
            self.average = average
            self.maximum = maximum
        }
    }
}
