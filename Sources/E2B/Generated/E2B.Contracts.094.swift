public import Coder
import Coder_Macros
public import E2B_Types
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var deliveries: E2BContracts.API.Events.Webhooks.Deliveries { get }
            var stats: E2BContracts.API.Events.Webhooks.Stats { get }
            func list() async throws(E2B.Failure) -> [E2B.WebhookDetail]
            func create(_ request: E2BContracts.API.Events.Webhooks.Request.Create) async throws(E2B.Failure) -> E2B.WebhookCreation
            func get(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure) -> E2B.WebhookDetail
            func update(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: E2BContracts.API.Events.Webhooks.Request.Update) async throws(E2B.Failure) -> E2B.WebhookDetail
            func delete(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Events.Webhooks: HTTP.Interface {}

extension E2BContracts.API.Events.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events/webhooks"
    }
}

extension E2BContracts.API.Events.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "events/webhooks"
        HTTP.Body.json(E2BContracts.API.Events.Webhooks.Request.Create.self)
    }
}

extension E2BContracts.API.Events.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension E2BContracts.API.Events.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "events/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(E2BContracts.API.Events.Webhooks.Request.Update.self)
    }
}

extension E2BContracts.API.Events.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "events/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension E2BContracts.API.Events.Webhooks {
    public enum Request {}
}

extension E2BContracts.API.Events.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var events: [String]
        @Named("signatureSecret")
        public var signatureSecret: String
        public var enabled: Bool?

        public init(name: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, events: [String], signatureSecret: String, enabled: Bool? = nil) {
            self.name = name
            self.url = url
            self.events = events
            self.signatureSecret = signatureSecret
            self.enabled = enabled
        }
    }
}

extension E2BContracts.API.Events.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var name: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var events: [String]?
        @Named("signatureSecret")
        public var signatureSecret: String?

        public init(enabled: Bool? = nil, name: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, events: [String]? = nil, signatureSecret: String? = nil) {
            self.enabled = enabled
            self.name = name
            self.url = url
            self.events = events
            self.signatureSecret = signatureSecret
        }
    }
}
