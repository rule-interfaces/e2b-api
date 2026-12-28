public import Coder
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

extension E2BContracts.API.Clusters.Rigs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Errors: Errors.Interface, Sendable {
        public protocol Interface {
            func list(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, rigId: String, _ query: E2BContracts.API.Clusters.Rigs.Errors.Request.ListQuery) async throws(E2B.Failure) -> [E2B.RigError]
        }
    }
}

extension E2BContracts.API.Clusters.Rigs.Errors: HTTP.Interface {}

extension E2BContracts.API.Clusters.Rigs.Errors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "clusters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "rigs"
        \.rigId
        "errors"
        HTTP.Query.form(E2BContracts.API.Clusters.Rigs.Errors.Request.ListQuery.self)
    }
}

extension E2BContracts.API.Clusters.Rigs.Errors {
    public enum Request {}
}

extension E2BContracts.API.Clusters.Rigs.Errors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?

        public init(limit: Int32? = nil) {
            self.limit = limit
        }
    }
}
