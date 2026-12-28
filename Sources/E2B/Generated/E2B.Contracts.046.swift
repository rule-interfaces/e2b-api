public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unstable: Unstable.Interface, Sendable {
        public protocol Interface {
            var teams: E2BContracts.API.Unstable.Teams { get }
            var sandboxes: E2BContracts.API.Unstable.Sandboxes { get }
            var templates: E2BContracts.API.Unstable.Templates { get }
            var builds: E2BContracts.API.Unstable.Builds { get }
            var admin: E2BContracts.API.Unstable.Admin { get }
            var management: E2BContracts.API.Unstable.Management { get }
        }
    }
}

extension E2BContracts.API.Unstable: HTTP.Interface {}
