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
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var metrics: E2BContracts.API.Sandboxes.Metrics { get }
            var logs: E2BContracts.API.Sandboxes.Logs { get }
            var pausedRetention: E2BContracts.API.Sandboxes.PausedRetention { get }
            var network: E2BContracts.API.Sandboxes.Network { get }
            func list(_ query: E2BContracts.API.Sandboxes.Request.ListQuery) async throws(E2B.Failure) -> [E2B.ListedSandbox]
            func create(_ request: E2BContracts.API.Sandboxes.Request.Create) async throws(E2B.Failure) -> E2B.Sandbox
            func get(sandboxId: String) async throws(E2B.Failure) -> E2B.SandboxDetail
            func delete(sandboxId: String) async throws(E2B.Failure)
            func pause(sandboxId: String, _ request: E2BContracts.API.Sandboxes.Request.Pause) async throws(E2B.Failure)
            func resume(sandboxId: String, _ request: E2BContracts.API.Sandboxes.Request.Resume) async throws(E2B.Failure) -> E2B.Sandbox
            func fork(
                sandboxId: String,
                _ headers: E2BContracts.API.Sandboxes.Request.ForkHeaders,
                _ request: E2BContracts.API.Sandboxes.Request.Fork
            ) async throws(E2B.Failure) -> [E2B.SandboxForkResult]
            func connect(sandboxId: String, _ request: E2BContracts.API.Sandboxes.Request.Connect) async throws(E2B.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, E2B.Sandbox>
            func timeout(sandboxId: String, _ request: E2BContracts.API.Sandboxes.Request.Timeout) async throws(E2B.Failure)
            func refresh(sandboxId: String, _ request: E2BContracts.API.Sandboxes.Request.Refresh) async throws(E2B.Failure)
            func snapshots(
                sandboxId: String,
                _ headers: E2BContracts.API.Sandboxes.Request.SnapshotsHeaders,
                _ request: E2BContracts.API.Sandboxes.Request.Snapshots
            ) async throws(E2B.Failure) -> E2B.SnapshotInfo
        }
    }
}

extension E2BContracts.API.Sandboxes: HTTP.Interface {}

extension E2BContracts.API.Sandboxes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sandboxes"
        HTTP.Query.form(E2BContracts.API.Sandboxes.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Sandboxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sandboxes"
        HTTP.Body.json(E2BContracts.API.Sandboxes.Request.Create.self)
    }
}

extension E2BContracts.API.Sandboxes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("sandboxes/metrics")
        "sandboxes"
        \.sandboxId
    }
}

extension E2BContracts.API.Sandboxes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "sandboxes"
        \.sandboxId
    }
}

extension E2BContracts.API.Sandboxes.Pause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sandboxes"
        \.sandboxId
        "pause"
        HTTP.Body.json(E2BContracts.API.Sandboxes.Request.Pause.self)
    }
}

extension E2BContracts.API.Sandboxes.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sandboxes"
        \.sandboxId
        "resume"
        HTTP.Body.json(E2BContracts.API.Sandboxes.Request.Resume.self)
    }
}

extension E2BContracts.API.Sandboxes.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sandboxes"
        \.sandboxId
        "fork"
        HTTP.Header.record(E2BContracts.API.Sandboxes.Request.ForkHeaders.self)
        HTTP.Body.json(E2BContracts.API.Sandboxes.Request.Fork.self)
    }
}

extension E2BContracts.API.Sandboxes.Connect: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sandboxes"
        \.sandboxId
        "connect"
        HTTP.Body.json(E2BContracts.API.Sandboxes.Request.Connect.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<E2B.Sandbox.Codec>>, E2B.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(E2B.Sandbox.coder)), or: E2B.Failure.refusal)
    }
}

extension E2BContracts.API.Sandboxes.Timeout: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sandboxes"
        \.sandboxId
        "timeout"
        HTTP.Body.json(E2BContracts.API.Sandboxes.Request.Timeout.self)
    }
}

extension E2BContracts.API.Sandboxes.Refresh: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sandboxes"
        \.sandboxId
        "refreshes"
        HTTP.Body.json(E2BContracts.API.Sandboxes.Request.Refresh.self)
    }
}

extension E2BContracts.API.Sandboxes.Snapshots: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sandboxes"
        \.sandboxId
        "snapshots"
        HTTP.Header.record(E2BContracts.API.Sandboxes.Request.SnapshotsHeaders.self)
        HTTP.Body.json(E2BContracts.API.Sandboxes.Request.Snapshots.self)
    }
}

extension E2BContracts.API.Sandboxes {
    public enum Request {}
}

extension E2BContracts.API.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var metadata: String?

        public init(metadata: String? = nil) {
            self.metadata = metadata
        }
    }
}

extension E2BContracts.API.Sandboxes.Request {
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
        public var secure: Bool?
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
            secure: Bool? = nil,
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
            self.secure = secure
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

extension E2BContracts.API.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pause: Hashable, Sendable, JSON.Coded {
        public var memory: Bool?
        @Named("requireHealthyGuest")
        public var requireHealthyGuest: Bool?

        public init(memory: Bool? = nil, requireHealthyGuest: Bool? = nil) {
            self.memory = memory
            self.requireHealthyGuest = requireHealthyGuest
        }
    }
}

extension E2BContracts.API.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resume: Hashable, Sendable, JSON.Coded {
        public var timeout: Int32?
        @Named("cpuCount")
        public var cpuCount: Int32?
        @Named("memoryMB")
        public var memoryMb: Int32?
        @Named("autoPause")
        public var autoPause: Bool?
        public var memory: Bool?

        public init(timeout: Int32? = nil, cpuCount: Int32? = nil, memoryMb: Int32? = nil, autoPause: Bool? = nil, memory: Bool? = nil) {
            self.timeout = timeout
            self.cpuCount = cpuCount
            self.memoryMb = memoryMb
            self.autoPause = autoPause
            self.memory = memory
        }
    }
}

extension E2BContracts.API.Sandboxes.Request {
    public struct ForkHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension E2BContracts.API.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var timeout: Int32?
        public var count: Int32?

        public init(timeout: Int32? = nil, count: Int32? = nil) {
            self.timeout = timeout
            self.count = count
        }
    }
}

extension E2BContracts.API.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connect: Hashable, Sendable, JSON.Coded {
        public var timeout: Int32
        public var memory: Bool?

        public init(timeout: Int32, memory: Bool? = nil) {
            self.timeout = timeout
            self.memory = memory
        }
    }
}

extension E2BContracts.API.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeout: Hashable, Sendable, JSON.Coded {
        public var timeout: Int32

        public init(timeout: Int32) {
            self.timeout = timeout
        }
    }
}

extension E2BContracts.API.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refresh: Hashable, Sendable, JSON.Coded {
        public var duration: Int64?

        public init(duration: Int64? = nil) {
            self.duration = duration
        }
    }
}

extension E2BContracts.API.Sandboxes.Request {
    public struct SnapshotsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension E2BContracts.API.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshots: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var memory: Bool?

        public init(name: String? = nil, memory: Bool? = nil) {
            self.name = name
            self.memory = memory
        }
    }
}

extension E2BContracts.API.Sandboxes.Request.ForkHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.Sandboxes.Request.ForkHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension E2BContracts.API.Sandboxes.Request.SnapshotsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.Sandboxes.Request.SnapshotsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
