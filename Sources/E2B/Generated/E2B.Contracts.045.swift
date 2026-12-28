public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Management: Management.Interface, Sendable {
        public protocol Interface {
            var telemetry: E2BContracts.API.Unstable.Management.Telemetry { get }
            var clusters: E2BContracts.API.Unstable.Management.Clusters { get }
            var projects: E2BContracts.API.Unstable.Management.Projects { get }
        }
    }
}

extension E2BContracts.API.Unstable.Management: HTTP.Interface {}
