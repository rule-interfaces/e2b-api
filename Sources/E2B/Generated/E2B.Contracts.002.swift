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

extension E2BContracts.API.Teams.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Max: Max.Interface, Sendable {
        public protocol Interface {
            func get(teamId: String, _ query: E2BContracts.API.Teams.Metrics.Max.Request.GetQuery) async throws(E2B.Failure) -> E2B.MaxTeamMetric
        }
    }
}

extension E2BContracts.API.Teams.Metrics.Max: HTTP.Interface {}

extension E2BContracts.API.Teams.Metrics.Max.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
        \.teamId
        "metrics/max"
        HTTP.Query.form(E2BContracts.API.Teams.Metrics.Max.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Teams.Metrics.Max {
    public enum Request {}
}

extension E2BContracts.API.Teams.Metrics.Max.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metric: E2BContracts.API.Teams.Metrics.Max.Request.GetQuery.Metric
        public var start: Int64?
        public var end: Int64?

        public init(metric: E2BContracts.API.Teams.Metrics.Max.Request.GetQuery.Metric, start: Int64? = nil, end: Int64? = nil) {
            self.metric = metric
            self.start = start
            self.end = end
        }
    }
}

extension E2BContracts.API.Teams.Metrics.Max.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension E2BContracts.API.Teams.Metrics.Max.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case concurrentSandboxes = "concurrent_sandboxes"
        case sandboxStartRate = "sandbox_start_rate"
    }
}
