public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDeliveryGroup: Hashable, Sendable, JSON.Coded {
        @Named("eventId")
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventType")
        public var eventType: String
        @Named("sandboxId")
        public var sandboxId: String
        public var attempts: [E2B.WebhookDelivery]

        public init(eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, eventType: String, sandboxId: String, attempts: [E2B.WebhookDelivery]) {
            self.eventId = eventId
            self.eventType = eventType
            self.sandboxId = sandboxId
            self.attempts = attempts
        }
    }
}
