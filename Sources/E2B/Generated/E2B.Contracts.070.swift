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
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var files: E2BContracts.API.Templates.Files { get }
            var builds: E2BContracts.API.Templates.Builds { get }
            var tags: E2BContracts.API.Templates.Tags { get }
            var aliases: E2BContracts.API.Templates.Aliases { get }
            func list(_ query: E2BContracts.API.Templates.Request.ListQuery) async throws(E2B.Failure) -> [E2B.Template]
            func get(
                templateId: String,
                _ query: E2BContracts.API.Templates.Request.GetQuery
            ) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.Templates.Reply.GetHeaders, E2B.TemplateWithBuilds>
            func update(templateId: String, _ request: E2BContracts.API.Templates.Request.Update) async throws(E2B.Failure)
            func delete(templateId: String) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Templates: HTTP.Interface {}

extension E2BContracts.API.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        HTTP.Query.form(E2BContracts.API.Templates.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.templateId
        HTTP.Query.form(E2BContracts.API.Templates.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, E2BContracts.API.Templates.Reply.GetHeaders>, HTTP.Reply.JSON<E2B.TemplateWithBuilds.Codec>>, E2B.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(E2BContracts.API.Templates.Reply.GetHeaders.self), HTTP.Reply.JSON(E2B.TemplateWithBuilds.coder)), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.Templates.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "templates"
        \.templateId
        HTTP.Body.json(E2BContracts.API.Templates.Request.Update.self)
    }
}

extension E2BContracts.API.Templates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("templates/tags")
        "templates"
        \.templateId
    }
}

extension E2BContracts.API.Templates {
    public enum Request {}
}

extension E2BContracts.API.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamID")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension E2BContracts.API.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(nextToken: String? = nil, limit: Int32? = nil) {
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension E2BContracts.API.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var `public`: Bool?

        public init(public: Bool? = nil) {
            self.`public` = `public`
        }
    }
}

extension E2BContracts.API.Templates {
    public enum Reply {}
}

extension E2BContracts.API.Templates.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}

extension E2BContracts.API.Templates.Reply.GetHeaders {
    public static var names: [String] { ["X-Next-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xNextToken: values.xNextToken)
    }

    public var values: Values { .init(xNextToken: xNextToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.Templates.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Next-Token")
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}
