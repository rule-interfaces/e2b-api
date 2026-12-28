public import Coder
public import E2B_Types
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562

extension E2BContracts.API.Clusters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rigs: Rigs.Interface, Sendable {
        public protocol Interface {
            var capacity: E2BContracts.API.Clusters.Rigs.Capacity { get }
            var instances: E2BContracts.API.Clusters.Rigs.Instances { get }
            var errors: E2BContracts.API.Clusters.Rigs.Errors { get }
            func list(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure) -> [E2B.Rig]
        }
    }
}

extension E2BContracts.API.Clusters.Rigs: HTTP.Interface {}

extension E2BContracts.API.Clusters.Rigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "clusters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "rigs"
    }
}
