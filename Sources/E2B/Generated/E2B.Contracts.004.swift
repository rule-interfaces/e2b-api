public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var metrics: E2BContracts.API.Teams.Metrics { get }
        }
    }
}

extension E2BContracts.API.Teams: HTTP.Interface {}
