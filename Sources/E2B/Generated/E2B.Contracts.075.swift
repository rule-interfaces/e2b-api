public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Admin.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var kill: E2BContracts.API.Admin.Teams.Sandboxes.Kill { get }
        }
    }
}

extension E2BContracts.API.Admin.Teams.Sandboxes: HTTP.Interface {}
