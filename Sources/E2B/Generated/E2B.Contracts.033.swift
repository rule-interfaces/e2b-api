public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Unstable.Management {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Telemetry: Telemetry.Interface, Sendable {
        public protocol Interface {
            var names: E2BContracts.API.Unstable.Management.Telemetry.Names { get }
        }
    }
}

extension E2BContracts.API.Unstable.Management.Telemetry: HTTP.Interface {}
