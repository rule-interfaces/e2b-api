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

extension E2BContracts.API.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(sandboxId: String, _ query: E2BContracts.API.Sandboxes.Logs.Request.GetQuery) async throws(E2B.Failure) -> E2B.SandboxLogs
        }
    }
}

extension E2BContracts.API.Sandboxes.Logs: HTTP.Interface {}

extension E2BContracts.API.Sandboxes.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sandboxes"
        \.sandboxId
        "logs"
        HTTP.Query.form(E2BContracts.API.Sandboxes.Logs.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Sandboxes.Logs {
    public enum Request {}
}

extension E2BContracts.API.Sandboxes.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var start: Int64?
        public var limit: Int32?

        public init(start: Int64? = nil, limit: Int32? = nil) {
            self.start = start
            self.limit = limit
        }
    }
}
