public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var sandboxes: E2BContracts.API.V2.Sandboxes { get }
            var templates: E2BContracts.API.V2.Templates { get }
        }
    }
}

extension E2BContracts.API.V2: HTTP.Interface {}
