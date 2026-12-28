import Coder_Macros
public import E2B_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension E2BContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: E2BContracts.API.V3.Templates.Request.CreateHeaders,
                _ request: E2BContracts.API.V3.Templates.Request.Create
            ) async throws(E2B.Failure) -> E2B.TemplateRequestResponseV3
        }
    }
}

extension E2BContracts.API.V3.Templates: HTTP.Interface {}

extension E2BContracts.API.V3.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/templates"
        HTTP.Header.record(E2BContracts.API.V3.Templates.Request.CreateHeaders.self)
        HTTP.Body.json(E2BContracts.API.V3.Templates.Request.Create.self)
    }
}

extension E2BContracts.API.V3.Templates {
    public enum Request {}
}

extension E2BContracts.API.V3.Templates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension E2BContracts.API.V3.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var tags: [String]?
        public var alias: String?
        @Named("teamID")
        public var teamId: String?
        @Named("cpuCount")
        public var cpuCount: Int32?
        @Named("maxCpuCount")
        public var maxCpuCount: Int32?
        @Named("memoryMB")
        public var memoryMb: Int32?
        @Named("maxMemoryMB")
        public var maxMemoryMb: Int32?
        @Named("minFreeDiskMb")
        public var minFreeDiskMb: Int32?

        public init(
            name: String? = nil,
            tags: [String]? = nil,
            alias: String? = nil,
            teamId: String? = nil,
            cpuCount: Int32? = nil,
            maxCpuCount: Int32? = nil,
            memoryMb: Int32? = nil,
            maxMemoryMb: Int32? = nil,
            minFreeDiskMb: Int32? = nil
        ) {
            self.name = name
            self.tags = tags
            self.alias = alias
            self.teamId = teamId
            self.cpuCount = cpuCount
            self.maxCpuCount = maxCpuCount
            self.memoryMb = memoryMb
            self.maxMemoryMb = maxMemoryMb
            self.minFreeDiskMb = minFreeDiskMb
        }
    }
}

extension E2BContracts.API.V3.Templates.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension E2BContracts.API.V3.Templates.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
