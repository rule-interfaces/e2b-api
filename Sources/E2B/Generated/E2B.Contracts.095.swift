public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var sandboxes: E2BContracts.API.Events.Sandboxes { get }
            var webhooks: E2BContracts.API.Events.Webhooks { get }
        }
    }
}

extension E2BContracts.API.Events: HTTP.Interface {}
