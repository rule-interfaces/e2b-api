public import Coder
public import E2B_Types
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface

extension E2BContracts.API.Unstable.Management {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clusters: Clusters.Interface, Sendable {
        public protocol Interface {
            var registration: E2BContracts.API.Unstable.Management.Clusters.Registration { get }
            var projects: E2BContracts.API.Unstable.Management.Clusters.Projects { get }
            var deletion: E2BContracts.API.Unstable.Management.Clusters.Deletion { get }
            var destroyReadiness: E2BContracts.API.Unstable.Management.Clusters.DestroyReadiness { get }
            func delete(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Unstable.Management.Clusters: HTTP.Interface {}

extension E2BContracts.API.Unstable.Management.Clusters.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "unstable/management/clusters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
