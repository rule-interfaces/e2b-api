public import Coder
import Coder_Macros
public import E2B_Types
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension E2BContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var logs: E2BContracts.API.V2.Sandboxes.Logs { get }
            func list(_ query: E2BContracts.API.V2.Sandboxes.Request.ListQuery) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.V2.Sandboxes.Reply.ListHeaders, [E2B.ListedSandbox]>
            func create(_ headers: E2BContracts.API.V2.Sandboxes.Request.CreateHeaders, _ request: E2BContracts.API.V2.Sandboxes.Request.Create) async throws(E2B.Failure) -> E2B.Sandbox
            func connect(sandboxId: String, _ request: E2BContracts.API.V2.Sandboxes.Request.Connect) async throws(E2B.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, E2B.Sandbox>
        }
    }
}

extension E2BContracts.API.V2.Sandboxes: HTTP.Interface {}

extension E2BContracts.API.V2.Sandboxes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes"
        HTTP.Query.form(E2BContracts.API.V2.Sandboxes.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, E2BContracts.API.V2.Sandboxes.Reply.ListHeaders>, HTTP.Reply.JSON<[E2B.ListedSandbox].Codec>>, E2B.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(E2BContracts.API.V2.Sandboxes.Reply.ListHeaders.self), HTTP.Reply.JSON([E2B.ListedSandbox].coder)), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.V2.Sandboxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes"
        HTTP.Header.record(E2BContracts.API.V2.Sandboxes.Request.CreateHeaders.self)
        HTTP.Body.json(E2BContracts.API.V2.Sandboxes.Request.Create.self)
    }
}

extension E2BContracts.API.V2.Sandboxes.Connect: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes"
        \.sandboxId
        "connect"
        HTTP.Body.json(E2BContracts.API.V2.Sandboxes.Request.Connect.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<E2B.Sandbox.Codec>>, E2B.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(E2B.Sandbox.coder)), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.V2.Sandboxes {
    public enum Request {}
}

extension E2BContracts.API.V2.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var metadata: String?
        public var state: E2B.Joined<E2BContracts.API.V2.Sandboxes.Request.ListQuery.State>?
        public var order: E2BContracts.API.V2.Sandboxes.Request.ListQuery.Order?
        @Named("startedAfter")
        public var startedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var template: String?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(
            metadata: String? = nil,
            state: E2B.Joined<E2BContracts.API.V2.Sandboxes.Request.ListQuery.State>? = nil,
            order: E2BContracts.API.V2.Sandboxes.Request.ListQuery.Order? = nil,
            startedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            template: String? = nil,
            nextToken: String? = nil,
            limit: Int32? = nil
        ) {
            self.metadata = metadata
            self.state = state
            self.order = order
            self.startedAfter = startedAfter
            self.template = template
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension E2BContracts.API.V2.Sandboxes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension E2BContracts.API.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("templateID")
        public var templateId: String
        public var timeout: Int32?
        @Named("cpuCount")
        public var cpuCount: Int32?
        @Named("memoryMB")
        public var memoryMb: Int32?
        @Named("autoPause")
        public var autoPause: Bool?
        @Named("autoPauseMemory")
        public var autoPauseMemory: Bool?
        @Named("autoResume")
        public var autoResume: E2B.SandboxAutoResumeConfig?
        @Named("pausedRetentionSeconds")
        public var pausedRetentionSeconds: Int64?
        public var allowInternetAccess: Bool?
        public var network: E2B.SandboxNetworkConfig?
        public var metadata: JSON?
        @Named("envVars")
        public var envVars: JSON?
        public var mcp: JSON?
        public var iam: E2B.SandboxIam?
        @Named("volumeMounts")
        public var volumeMounts: [E2B.SandboxVolumeMount]?

        public init(
            templateId: String,
            timeout: Int32? = nil,
            cpuCount: Int32? = nil,
            memoryMb: Int32? = nil,
            autoPause: Bool? = nil,
            autoPauseMemory: Bool? = nil,
            autoResume: E2B.SandboxAutoResumeConfig? = nil,
            pausedRetentionSeconds: Int64? = nil,
            allowInternetAccess: Bool? = nil,
            network: E2B.SandboxNetworkConfig? = nil,
            metadata: JSON? = nil,
            envVars: JSON? = nil,
            mcp: JSON? = nil,
            iam: E2B.SandboxIam? = nil,
            volumeMounts: [E2B.SandboxVolumeMount]? = nil
        ) {
            self.templateId = templateId
            self.timeout = timeout
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
            self.autoPause = autoPause
            self.autoPauseMemory = autoPauseMemory
            self.autoResume = autoResume
            self.pausedRetentionSeconds = pausedRetentionSeconds
            self.allowInternetAccess = allowInternetAccess
            self.network = network
            self.metadata = metadata
            self.envVars = envVars
            self.mcp = mcp
            self.iam = iam
            self.volumeMounts = volumeMounts
        }
    }
}

extension E2BContracts.API.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connect: Hashable, Sendable, JSON.Coded {
        public var timeout: Int32?
        public var memory: Bool?
        @Named("memoryMB")
        public var memoryMb: Int32?
        @Named("cpuCount")
        public var cpuCount: Int32?

        public init(timeout: Int32? = nil, memory: Bool? = nil, memoryMb: Int32? = nil, cpuCount: Int32? = nil) {
            self.timeout = timeout
            self.memory = memory
            self.memoryMb = memoryMb
            self.cpuCount = cpuCount
        }
    }
}

extension E2BContracts.API.V2.Sandboxes {
    public enum Reply {}
}

extension E2BContracts.API.V2.Sandboxes.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xNextToken: String?
        public var xTotalRunning: Int32?

        public init(xNextToken: String? = nil, xTotalRunning: Int32? = nil) {
            self.xNextToken = xNextToken
            self.xTotalRunning = xTotalRunning
        }
    }
}

extension E2BContracts.API.V2.Sandboxes.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension E2BContracts.API.V2.Sandboxes.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension E2BContracts.API.V2.Sandboxes.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case running
        case paused
    }
}

extension E2BContracts.API.V2.Sandboxes.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension E2BContracts.API.V2.Sandboxes.Reply.ListHeaders {
    public static var names: [String] { ["X-Next-Token", "X-Total-Running"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xNextToken: values.xNextToken, xTotalRunning: values.xTotalRunning)
    }

    public var values: Values { .init(xNextToken: xNextToken, xTotalRunning: xTotalRunning) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.V2.Sandboxes.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Next-Token")
        public var xNextToken: String?
        @Named("X-Total-Running")
        public var xTotalRunning: Int32?

        public init(xNextToken: String? = nil, xTotalRunning: Int32? = nil) {
            self.xNextToken = xNextToken
            self.xTotalRunning = xTotalRunning
        }
    }
}

extension E2BContracts.API.V2.Sandboxes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.V2.Sandboxes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
