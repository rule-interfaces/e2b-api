public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var templates: E2BContracts.API.V3.Templates { get }
        }
    }
}

extension E2BContracts.API.V3: HTTP.Interface {}
