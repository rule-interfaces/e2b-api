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

extension E2BContracts.API.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            var status: E2BContracts.API.Templates.Builds.Status { get }
            var logs: E2BContracts.API.Templates.Builds.Logs { get }
            func list(
                templateId: String,
                _ query: E2BContracts.API.Templates.Builds.Request.ListQuery
            ) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.Templates.Builds.Reply.ListHeaders, [E2B.TemplateBuildWithTags]>
        }
    }
}

extension E2BContracts.API.Templates.Builds: HTTP.Interface {}

extension E2BContracts.API.Templates.Builds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("templates/aliases/{}")
        "templates"
        \.templateId
        "builds"
        HTTP.Query.form(E2BContracts.API.Templates.Builds.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, E2BContracts.API.Templates.Builds.Reply.ListHeaders>, HTTP.Reply.JSON<[E2B.TemplateBuildWithTags].Codec>>,
            E2B.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(E2BContracts.API.Templates.Builds.Reply.ListHeaders.self), HTTP.Reply.JSON([E2B.TemplateBuildWithTags].coder)), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.Templates.Builds {
    public enum Request {}
}

extension E2BContracts.API.Templates.Builds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        public var statuses: E2B.Joined<E2BContracts.API.Templates.Builds.Request.ListQuery.Statuses>?
        public var tags: E2B.Joined<String>?

        public init(nextToken: String? = nil, limit: Int32? = nil, statuses: E2B.Joined<E2BContracts.API.Templates.Builds.Request.ListQuery.Statuses>? = nil, tags: E2B.Joined<String>? = nil) {
            self.nextToken = nextToken
            self.limit = limit
            self.statuses = statuses
            self.tags = tags
        }
    }
}

extension E2BContracts.API.Templates.Builds {
    public enum Reply {}
}

extension E2BContracts.API.Templates.Builds.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}

extension E2BContracts.API.Templates.Builds.Request.ListQuery.Statuses {
    public var description: String { rawValue }
}

extension E2BContracts.API.Templates.Builds.Request.ListQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case building
        case waiting
        case ready
        case error
    }
}

extension E2BContracts.API.Templates.Builds.Reply.ListHeaders {
    public static var names: [String] { ["X-Next-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xNextToken: values.xNextToken)
    }

    public var values: Values { .init(xNextToken: xNextToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.Templates.Builds.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Next-Token")
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}
