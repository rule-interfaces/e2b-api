public import Coder
public import E2B_Types
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface

extension E2BContracts.API.Unstable.Management.Clusters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registration: Registration.Interface, Sendable {
        public protocol Interface {
            func delete(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(E2B.Failure)
        }
    }
}

extension E2BContracts.API.Unstable.Management.Clusters.Registration: HTTP.Interface {}

extension E2BContracts.API.Unstable.Management.Clusters.Registration.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "unstable/management/clusters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "registration"
    }
}
