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

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func list(_ query: E2BContracts.API.Snapshots.Request.ListQuery) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.Snapshots.Reply.ListHeaders, [E2B.SnapshotInfo]>
        }
    }
}

extension E2BContracts.API.Snapshots: HTTP.Interface {}

extension E2BContracts.API.Snapshots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "snapshots"
        HTTP.Query.form(E2BContracts.API.Snapshots.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, E2BContracts.API.Snapshots.Reply.ListHeaders>, HTTP.Reply.JSON<[E2B.SnapshotInfo].Codec>>, E2B.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(E2BContracts.API.Snapshots.Reply.ListHeaders.self), HTTP.Reply.JSON([E2B.SnapshotInfo].coder)), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.Snapshots {
    public enum Request {}
}

extension E2BContracts.API.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("sandboxID")
        public var sandboxId: String?
        public var name: String?
        public var limit: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(sandboxId: String? = nil, name: String? = nil, limit: Int32? = nil, nextToken: String? = nil) {
            self.sandboxId = sandboxId
            self.name = name
            self.limit = limit
            self.nextToken = nextToken
        }
    }
}

extension E2BContracts.API.Snapshots {
    public enum Reply {}
}

extension E2BContracts.API.Snapshots.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}

extension E2BContracts.API.Snapshots.Reply.ListHeaders {
    public static var names: [String] { ["X-Next-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xNextToken: values.xNextToken)
    }

    public var values: Values { .init(xNextToken: xNextToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.Snapshots.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Next-Token")
        public var xNextToken: String?

        public init(xNextToken: String? = nil) {
            self.xNextToken = xNextToken
        }
    }
}
