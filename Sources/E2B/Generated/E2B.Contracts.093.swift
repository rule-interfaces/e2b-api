public import Coder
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
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: E2BContracts.API.Events.Webhooks.Stats.Request.GetQuery) async throws(E2B.Failure) -> E2B.WebhookDeliveryStats
        }
    }
}

extension E2BContracts.API.Events.Webhooks.Stats: HTTP.Interface {}

extension E2BContracts.API.Events.Webhooks.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "stats"
        HTTP.Query.form(E2BContracts.API.Events.Webhooks.Stats.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Events.Webhooks.Stats {
    public enum Request {}
}

extension E2BContracts.API.Events.Webhooks.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.start = start
            self.end = end
        }
    }
}
