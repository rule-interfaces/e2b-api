public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            var teams: E2BContracts.API.Admin.Teams { get }
            var sandboxes: E2BContracts.API.Admin.Sandboxes { get }
        }
    }
}

extension E2BContracts.API.Admin: HTTP.Interface {}
