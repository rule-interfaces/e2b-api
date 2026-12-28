public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clusters: Clusters.Interface, Sendable {
        public protocol Interface {
            var rigs: E2BContracts.API.Clusters.Rigs { get }
        }
    }
}

extension E2BContracts.API.Clusters: HTTP.Interface {}
