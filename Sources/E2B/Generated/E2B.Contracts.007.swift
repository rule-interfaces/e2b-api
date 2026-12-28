public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var status: E2BContracts.API.Unstable.Teams.Status { get }
            var limits: E2BContracts.API.Unstable.Teams.Limits { get }
        }
    }
}

extension E2BContracts.API.Unstable.Teams: HTTP.Interface {}
