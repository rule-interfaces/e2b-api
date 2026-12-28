public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Unstable.Management.Telemetry {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Names: Names.Interface, Sendable {
        public protocol Interface {
            func get() async throws(E2B.Failure) -> E2B.TelemetryNames
        }
    }
}

extension E2BContracts.API.Unstable.Management.Telemetry.Names: HTTP.Interface {}

extension E2BContracts.API.Unstable.Management.Telemetry.Names.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/management/telemetry/names"
    }
}
