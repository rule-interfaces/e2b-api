public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            var sandboxes: E2BContracts.API.Unstable.Admin.Sandboxes { get }
            var teams: E2BContracts.API.Unstable.Admin.Teams { get }
            var clusters: E2BContracts.API.Unstable.Admin.Clusters { get }
            var templates: E2BContracts.API.Unstable.Admin.Templates { get }
        }
    }
}

extension E2BContracts.API.Unstable.Admin: HTTP.Interface {}
