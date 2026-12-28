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

extension E2BContracts.API.Clusters.Rigs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            func delete(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, instanceId: String, _ query: E2BContracts.API.Clusters.Rigs.Instances.Request.DeleteQuery) async throws(E2B.Failure)
            func list(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, rigId: String) async throws(E2B.Failure) -> [E2B.RigInstance]
        }
    }
}

extension E2BContracts.API.Clusters.Rigs.Instances: HTTP.Interface {}

extension E2BContracts.API.Clusters.Rigs.Instances.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "clusters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "rigs/instances"
        \.instanceId
        HTTP.Query.form(E2BContracts.API.Clusters.Rigs.Instances.Request.DeleteQuery.self)
    }
}

extension E2BContracts.API.Clusters.Rigs.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "clusters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "rigs"
        \.rigId
        "instances"
    }
}

extension E2BContracts.API.Clusters.Rigs.Instances {
    public enum Request {}
}

extension E2BContracts.API.Clusters.Rigs.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("decrementDesired")
        public var decrementDesired: Bool

        public init(decrementDesired: Bool) {
            self.decrementDesired = decrementDesired
        }
    }
}
