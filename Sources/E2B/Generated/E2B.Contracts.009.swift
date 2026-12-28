public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var record: E2BContracts.API.Unstable.Sandboxes.Record { get }
        }
    }
}

extension E2BContracts.API.Unstable.Sandboxes: HTTP.Interface {}
