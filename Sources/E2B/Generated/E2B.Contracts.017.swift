public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Unstable.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var overview: E2BContracts.API.Unstable.Admin.Sandboxes.Overview { get }
            var builds: E2BContracts.API.Unstable.Admin.Sandboxes.Builds { get }
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Sandboxes: HTTP.Interface {}
