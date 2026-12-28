public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var sandboxes: E2BContracts.API.Admin.Teams.Sandboxes { get }
            var builds: E2BContracts.API.Admin.Teams.Builds { get }
            var apiKeys: E2BContracts.API.Admin.Teams.ApiKeys { get }
        }
    }
}

extension E2BContracts.API.Admin.Teams: HTTP.Interface {}
