public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Admin.Cluster {
    public struct Teams: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Admin.Cluster {
    public var teams: E2B.Path.Unstable.Admin.Cluster.Teams { .init(contract: contract, clusterId: clusterId) }
}

extension E2B.Path.Unstable.Admin.Cluster.Teams {
    public func list(
        limit: Int32? = nil,
        offset: Int32? = nil,
        sortBy: E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortBy? = nil,
        sortOrder: E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery.SortOrder? = nil
    ) async throws(E2B.Failure) -> E2B.ClusterTeamListResponse {
        try await self.contract.unstable.admin.clusters.teams.list(
            clusterId: self.clusterId,
            E2BContracts.API.Unstable.Admin.Clusters.Teams.Request.ListQuery(limit: limit, offset: offset, sortBy: sortBy, sortOrder: sortOrder)
        )
    }
}
