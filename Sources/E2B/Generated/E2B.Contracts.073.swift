public import Coder
import Coder_Macros
public import E2B_Types
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            var sandboxes: E2BContracts.API.Nodes.Sandboxes { get }
            func list(_ query: E2BContracts.API.Nodes.Request.ListQuery) async throws(E2B.Failure) -> [E2B.Node]
            func get(nodeId: String, _ query: E2BContracts.API.Nodes.Request.GetQuery) async throws(E2B.Failure) -> E2B.NodeDetail
            func update(nodeId: String, _ request: E2BContracts.API.Nodes.Request.Update) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Nodes: HTTP.Interface {}

extension E2BContracts.API.Nodes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "nodes"
        HTTP.Query.form(E2BContracts.API.Nodes.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Nodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "nodes"
        \.nodeId
        HTTP.Query.form(E2BContracts.API.Nodes.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Nodes.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "nodes"
        \.nodeId
        HTTP.Body.json(E2BContracts.API.Nodes.Request.Update.self)
    }
}

extension E2BContracts.API.Nodes {
    public enum Request {}
}

extension E2BContracts.API.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("clusterID")
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clusterId = clusterId
        }
    }
}

extension E2BContracts.API.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("clusterID")
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clusterId = clusterId
        }
    }
}

extension E2BContracts.API.Nodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: E2BContracts.API.Nodes.Request.Update.Status
        @Named("clusterID")
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var owner: String?
        public var force: Bool?

        public init(status: E2BContracts.API.Nodes.Request.Update.Status, clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, owner: String? = nil, force: Bool? = nil) {
            self.status = status
            self.clusterId = clusterId
            self.owner = owner
            self.force = force
        }
    }
}

extension E2BContracts.API.Nodes.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "draining": .draining
            case "connecting": .connecting
            case "unhealthy": .unhealthy
            case "standby": .standby
            case "shutting_down": .shuttingDown
            case "not_ready": .notReady
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .draining: "draining"
        case .connecting: "connecting"
        case .unhealthy: "unhealthy"
        case .standby: "standby"
        case .shuttingDown: "shutting_down"
        case .notReady: "not_ready"
        case .other(let value): value
        }
    }
}

extension E2BContracts.API.Nodes.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case draining
        case connecting
        case unhealthy
        case standby
        case shuttingDown
        case notReady
        case other(String)
    }
}
