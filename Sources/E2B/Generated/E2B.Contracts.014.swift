public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Unstable.Admin.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overview: Overview.Interface, Sendable {
        public protocol Interface {
            func get(sandboxId: String) async throws(E2B.Failure) -> E2B.AdminSandboxOverview
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Overview: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Sandboxes.Overview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/admin/sandboxes"
        \.sandboxId
        "overview"
    }
}
