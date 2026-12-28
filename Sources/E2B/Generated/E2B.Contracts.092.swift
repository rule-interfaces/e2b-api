public import Coder
import Coder_Macros
public import E2B_Types
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension E2BContracts.API.Events.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deliveries: Deliveries.Interface, Sendable {
        public protocol Interface {
            func list(
                webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery
            ) async throws(E2B.Failure) -> E2B.WebhookDeliveriesListPayload
        }
    }
}

extension E2BContracts.API.Events.Webhooks.Deliveries: HTTP.Interface {}

extension E2BContracts.API.Events.Webhooks.Deliveries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "deliveries"
        HTTP.Query.form(E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Events.Webhooks.Deliveries {
    public enum Request {}
}

extension E2BContracts.API.Events.Webhooks.Deliveries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int32?
        @Named("orderAsc")
        public var orderAsc: Bool?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryStatus")
        public var deliveryStatus: E2B.Joined<E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery.DeliveryStatus>?
        @Named("eventType")
        public var eventType: E2B.Joined<String>?

        public init(
            cursor: String? = nil,
            limit: Int32? = nil,
            orderAsc: Bool? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryStatus: E2B.Joined<E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery.DeliveryStatus>? = nil,
            eventType: E2B.Joined<String>? = nil
        ) {
            self.cursor = cursor
            self.limit = limit
            self.orderAsc = orderAsc
            self.start = start
            self.end = end
            self.deliveryStatus = deliveryStatus
            self.eventType = eventType
        }
    }
}

extension E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery.DeliveryStatus {
    public var description: String { rawValue }
}

extension E2BContracts.API.Events.Webhooks.Deliveries.Request.ListQuery {
    public enum DeliveryStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failed
    }
}
