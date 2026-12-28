public import E2B_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension E2BContracts.API.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: E2BContracts.API.Sandboxes.Metrics.Request.GetQuery) async throws(E2B.Failure) -> E2B.SandboxesWithMetrics
            func list(sandboxId: String, _ query: E2BContracts.API.Sandboxes.Metrics.Request.ListQuery) async throws(E2B.Failure) -> [E2B.SandboxMetric]
        }
    }
}

extension E2BContracts.API.Sandboxes.Metrics: HTTP.Interface {}

extension E2BContracts.API.Sandboxes.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sandboxes/metrics"
        HTTP.Query.form(E2BContracts.API.Sandboxes.Metrics.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Sandboxes.Metrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sandboxes"
        \.sandboxId
        "metrics"
        HTTP.Query.form(E2BContracts.API.Sandboxes.Metrics.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Sandboxes.Metrics {
    public enum Request {}
}

extension E2BContracts.API.Sandboxes.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var sandboxIds: E2B.Joined<String>

        public init(sandboxIds: E2B.Joined<String>) {
            self.sandboxIds = sandboxIds
        }
    }
}

extension E2BContracts.API.Sandboxes.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var start: Int64?
        public var end: Int64?

        public init(start: Int64? = nil, end: Int64? = nil) {
            self.start = start
            self.end = end
        }
    }
}
