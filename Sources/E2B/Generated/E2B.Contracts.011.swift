public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var search: E2BContracts.API.Unstable.Templates.Search { get }
        }
    }
}

extension E2BContracts.API.Unstable.Templates: HTTP.Interface {}
