import Coder_Macros
public import E2B_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: E2BContracts.API.Secrets.Request.ListQuery) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.Secrets.Reply.ListHeaders, [E2B.Secret]>
            func create(_ headers: E2BContracts.API.Secrets.Request.CreateHeaders, _ request: E2BContracts.API.Secrets.Request.Create) async throws(E2B.Failure) -> E2B.Secret
            func get(secretId: String, _ query: E2BContracts.API.Secrets.Request.GetQuery) async throws(E2B.Failure) -> E2B.Secret
            func update(secretId: String, _ request: E2BContracts.API.Secrets.Request.Update) async throws(E2B.Failure) -> E2B.Secret
            func delete(secretId: String) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Secrets: HTTP.Interface {}

extension E2BContracts.API.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "secrets"
        HTTP.Query.form(E2BContracts.API.Secrets.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, E2BContracts.API.Secrets.Reply.ListHeaders>, HTTP.Reply.JSON<[E2B.Secret].Codec>>, E2B.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(E2BContracts.API.Secrets.Reply.ListHeaders.self), HTTP.Reply.JSON([E2B.Secret].coder)), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "secrets"
        HTTP.Header.record(E2BContracts.API.Secrets.Request.CreateHeaders.self)
        HTTP.Body.json(E2BContracts.API.Secrets.Request.Create.self)
    }
}

extension E2BContracts.API.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "secrets"
        \.secretId
        HTTP.Query.form(E2BContracts.API.Secrets.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Secrets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "secrets"
        \.secretId
        HTTP.Body.json(E2BContracts.API.Secrets.Request.Update.self)
    }
}

extension E2BContracts.API.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "secrets"
        \.secretId
    }
}

extension E2BContracts.API.Secrets {
    public enum Request {}
}

extension E2BContracts.API.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(nextToken: String? = nil, limit: Int32? = nil) {
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension E2BContracts.API.Secrets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension E2BContracts.API.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var metadata: [String: String]?
        @Named("randomizedPlaceholder")
        public var randomizedPlaceholder: Bool?

        public init(name: String, value: String, metadata: [String: String]? = nil, randomizedPlaceholder: Bool? = nil) {
            self.name = name
            self.value = value
            self.metadata = metadata
            self.randomizedPlaceholder = randomizedPlaceholder
        }
    }
}

extension E2BContracts.API.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includePlaceholder")
        public var includePlaceholder: Bool?

        public init(includePlaceholder: Bool? = nil) {
            self.includePlaceholder = includePlaceholder
        }
    }
}

extension E2BContracts.API.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var metadata: [String: String]?

        public init(value: String, metadata: [String: String]? = nil) {
            self.value = value
            self.metadata = metadata
        }
    }
}

extension E2BContracts.API.Secrets {
    public enum Reply {}
}

extension E2BContracts.API.Secrets.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}

extension E2BContracts.API.Secrets.Reply.ListHeaders {
    public static var names: [String] { ["X-Next-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xNextToken: values.xNextToken)
    }

    public var values: Values { .init(xNextToken: xNextToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.Secrets.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Next-Token")
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}

extension E2BContracts.API.Secrets.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.Secrets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
