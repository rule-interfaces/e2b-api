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

extension E2BContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var builds: E2BContracts.API.V2.Templates.Builds { get }
            func list(_ query: E2BContracts.API.V2.Templates.Request.ListQuery) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.V2.Templates.Reply.ListHeaders, [E2B.Template]>
            func get(templateId: String) async throws(E2B.Failure) -> E2B.TemplateV2
            func update(templateId: String, _ request: E2BContracts.API.V2.Templates.Request.Update) async throws(E2B.Failure) -> E2B.TemplateUpdateResponse
        }
    }
}

extension E2BContracts.API.V2.Templates: HTTP.Interface {}

extension E2BContracts.API.V2.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/templates"
        HTTP.Query.form(E2BContracts.API.V2.Templates.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, E2BContracts.API.V2.Templates.Reply.ListHeaders>, HTTP.Reply.JSON<[E2B.Template].Codec>>, E2B.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(E2BContracts.API.V2.Templates.Reply.ListHeaders.self), HTTP.Reply.JSON([E2B.Template].coder)), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.V2.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/templates"
        \.templateId
    }
}

extension E2BContracts.API.V2.Templates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/templates"
        \.templateId
        HTTP.Body.json(E2BContracts.API.V2.Templates.Request.Update.self)
    }
}

extension E2BContracts.API.V2.Templates {
    public enum Request {}
}

extension E2BContracts.API.V2.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamID")
        public var teamId: String?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(teamId: String? = nil, nextToken: String? = nil, limit: Int32? = nil) {
            self.teamId = teamId
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension E2BContracts.API.V2.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var `public`: Bool?

        public init(public: Bool? = nil) {
            self.`public` = `public`
        }
    }
}

extension E2BContracts.API.V2.Templates {
    public enum Reply {}
}

extension E2BContracts.API.V2.Templates.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}

extension E2BContracts.API.V2.Templates.Reply.ListHeaders {
    public static var names: [String] { ["X-Next-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xNextToken: values.xNextToken)
    }

    public var values: Values { .init(xNextToken: xNextToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.V2.Templates.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Next-Token")
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}
