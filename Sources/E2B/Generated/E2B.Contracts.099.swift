public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Volumecontent: Volumecontent.Interface, Sendable {
        public protocol Interface {
            var path: E2BContracts.API.Volumecontent.Path { get }
            var dir: E2BContracts.API.Volumecontent.Dir { get }
            var file: E2BContracts.API.Volumecontent.File { get }
        }
    }
}

extension E2BContracts.API.Volumecontent: HTTP.Interface {}
