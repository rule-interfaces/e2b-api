public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2B {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookDelivery: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("teamId")
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("webhookId")
        public var webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventId")
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("sandboxId")
        public var sandboxId: String
        @Named("eventType")
        public var eventType: String
        public var status: E2B.WebhookDelivery.Status
        @Named("durationMs")
        public var durationMs: Int32
        @Named("requestBody")
        public var requestBody: String
        @Named("requestHeaders")
        public var requestHeaders: String
        @Named("requestUrl")
        public var requestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("responseBody")
        public var responseBody: String?
        @Named("responseHeaders")
        public var responseHeaders: String?
        @Named("responseHttpStatusCode")
        public var responseHttpStatusCode: Int32?
        @Named("errorClass")
        public var errorClass: E2B.WebhookDelivery.ErrorClass?
        @Named("errorMessage")
        public var errorMessage: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sandboxId: String,
            eventType: String,
            status: E2B.WebhookDelivery.Status,
            durationMs: Int32,
            requestBody: String,
            requestHeaders: String,
            requestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            responseBody: String? = nil,
            responseHeaders: String? = nil,
            responseHttpStatusCode: Int32? = nil,
            errorClass: E2B.WebhookDelivery.ErrorClass? = nil,
            errorMessage: String? = nil
        ) {
            self.id = id
            self.teamId = teamId
            self.webhookId = webhookId
            self.eventId = eventId
            self.sandboxId = sandboxId
            self.eventType = eventType
            self.status = status
            self.durationMs = durationMs
            self.requestBody = requestBody
            self.requestHeaders = requestHeaders
            self.requestUrl = requestUrl
            self.timestamp = timestamp
            self.responseBody = responseBody
            self.responseHeaders = responseHeaders
            self.responseHttpStatusCode = responseHttpStatusCode
            self.errorClass = errorClass
            self.errorMessage = errorMessage
        }
    }
}

extension E2B.WebhookDelivery.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension E2B.WebhookDelivery.ErrorClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http_error": .httpError
            case "dns_error": .dnsError
            case "timeout": .timeout
            case "transport_error": .transportError
            case "request_error": .requestError
            case "signature_error": .signatureError
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .httpError: "http_error"
        case .dnsError: "dns_error"
        case .timeout: "timeout"
        case .transportError: "transport_error"
        case .requestError: "request_error"
        case .signatureError: "signature_error"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension E2B.WebhookDelivery {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failed
        case other(String)
    }
}

extension E2B.WebhookDelivery {
    public enum ErrorClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case httpError
        case dnsError
        case timeout
        case transportError
        case requestError
        case signatureError
        case canceled
        case other(String)
    }
}
