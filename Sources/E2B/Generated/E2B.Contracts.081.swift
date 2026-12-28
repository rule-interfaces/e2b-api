public import E2B_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var runningCounts: E2BContracts.API.Admin.Sandboxes.RunningCounts { get }
            func get(sandboxId: String) async throws(E2B.Failure) -> E2B.AdminSandbox
        }
    }
}

extension E2BContracts.API.Admin.Sandboxes: HTTP.Interface {}

extension E2BContracts.API.Admin.Sandboxes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/sandboxes/running-counts")
        "admin/sandboxes"
        \.sandboxId
    }
}
