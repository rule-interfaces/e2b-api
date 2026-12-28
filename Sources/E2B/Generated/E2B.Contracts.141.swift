public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management.Cluster {
    public struct Projects: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management.Cluster {
    public var projects: E2B.Path.Unstable.Management.Cluster.Projects { .init(contract: contract, clusterId: clusterId) }
}

extension E2B.Path.Unstable.Management.Cluster.Projects {
    public func get() async throws(E2B.Failure) -> E2B.ManagementClusterProjects { try await self.contract.unstable.management.clusters.projects.get(clusterId: self.clusterId) }
}
