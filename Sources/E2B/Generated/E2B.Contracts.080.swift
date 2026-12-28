public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension E2BContracts.API.Admin.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RunningCounts: RunningCounts.Interface, Sendable {
        public protocol Interface {
            func get() async throws(E2B.Failure) -> [String: Int64]
        }
    }
}

extension E2BContracts.API.Admin.Sandboxes.RunningCounts: HTTP.Interface {}

extension E2BContracts.API.Admin.Sandboxes.RunningCounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/sandboxes/running-counts"
    }
}
