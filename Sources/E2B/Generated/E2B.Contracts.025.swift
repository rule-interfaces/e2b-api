public import HTTP
public import HTTP_Router_Interface
public import Interface

extension E2BContracts.API.Unstable.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clusters: Clusters.Interface, Sendable {
        public protocol Interface {
            var teamCounts: E2BContracts.API.Unstable.Admin.Clusters.TeamCounts { get }
            var teams: E2BContracts.API.Unstable.Admin.Clusters.Teams { get }
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Clusters: HTTP.Interface {}
