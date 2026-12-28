public import E2B_Types

extension E2B.Path.Unstable.Admin.Clusters {
    public struct TeamCounts: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin.Clusters {
    public var teamCounts: E2B.Path.Unstable.Admin.Clusters.TeamCounts { .init(contract: contract) }
}

extension E2B.Path.Unstable.Admin.Clusters.TeamCounts {
    public func get() async throws(E2B.Failure) -> E2B.ClusterTeamCountList { try await self.contract.unstable.admin.clusters.teamCounts.get() }
}
