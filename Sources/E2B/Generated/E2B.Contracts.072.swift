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
import JSON
import JSON_IETF_RFC_9562

extension E2BContracts.API.Nodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            func get(nodeId: String, _ query: E2BContracts.API.Nodes.Sandboxes.Request.GetQuery) async throws(E2B.Failure) -> E2B.NodeSandboxes
        }
    }
}

extension E2BContracts.API.Nodes.Sandboxes: HTTP.Interface {}

extension E2BContracts.API.Nodes.Sandboxes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "nodes"
        \.nodeId
        "sandboxes"
        HTTP.Query.form(E2BContracts.API.Nodes.Sandboxes.Request.GetQuery.self)
    }
}

extension E2BContracts.API.Nodes.Sandboxes {
    public enum Request {}
}

extension E2BContracts.API.Nodes.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("clusterID")
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clusterId = clusterId
        }
    }
}
