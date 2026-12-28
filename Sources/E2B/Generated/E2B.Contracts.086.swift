public import Coder
public import E2B_Types
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension E2BContracts.API.Clusters.Rigs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Capacity: Capacity.Interface, Sendable {
        public protocol Interface {
            func replace(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, rigId: String, _ request: E2BContracts.API.Clusters.Rigs.Capacity.Request.Replace) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Clusters.Rigs.Capacity: HTTP.Interface {}

extension E2BContracts.API.Clusters.Rigs.Capacity.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "clusters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "rigs"
        \.rigId
        "capacity"
        HTTP.Body.json(E2BContracts.API.Clusters.Rigs.Capacity.Request.Replace.self)
    }
}

extension E2BContracts.API.Clusters.Rigs.Capacity {
    public enum Request {}
}

extension E2BContracts.API.Clusters.Rigs.Capacity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var desired: Int32

        public init(desired: Int32) {
            self.desired = desired
        }
    }
}
