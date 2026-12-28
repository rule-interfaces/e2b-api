public import E2B_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(sandboxId: String, _ query: E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery) async throws(E2B.Failure) -> E2B.SandboxLogsV2Response
        }
    }
}

extension E2BContracts.API.V2.Sandboxes.Logs: HTTP.Interface {}

extension E2BContracts.API.V2.Sandboxes.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes"
        \.sandboxId
        "logs"
        HTTP.Query.form(E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.self)
    }
}

extension E2BContracts.API.V2.Sandboxes.Logs {
    public enum Request {}
}

extension E2BContracts.API.V2.Sandboxes.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cursor: Int64?
        public var limit: Int32?
        public var direction: E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Direction?
        public var level: E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Level?
        public var search: String?

        public init(
            cursor: Int64? = nil,
            limit: Int32? = nil,
            direction: E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Direction? = nil,
            level: E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Level? = nil,
            search: String? = nil
        ) {
            self.cursor = cursor
            self.limit = limit
            self.direction = direction
            self.level = level
            self.search = search
        }
    }
}

extension E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery.Level {
    public var description: String { rawValue }
}

extension E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case forward
        case backward
    }
}

extension E2BContracts.API.V2.Sandboxes.Logs.Request.GetQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case debug
        case info
        case warn
        case error
    }
}
