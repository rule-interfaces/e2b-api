public import E2B_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension E2BContracts.API.Unstable.Admin.Clusters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TeamCounts: TeamCounts.Interface, Sendable {
        public protocol Interface {
            func get() async throws(E2B.Failure) -> E2B.ClusterTeamCountList
        }
    }
}

extension E2BContracts.API.Unstable.Admin.Clusters.TeamCounts: HTTP.Interface {}

extension E2BContracts.API.Unstable.Admin.Clusters.TeamCounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "unstable/admin/clusters/team-counts"
    }
}
