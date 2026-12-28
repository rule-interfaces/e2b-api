public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management.Cluster {
    public struct DestroyReadiness: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management.Cluster {
    public var destroyReadiness: E2B.Path.Unstable.Management.Cluster.DestroyReadiness { .init(contract: contract, clusterId: clusterId) }
}

extension E2B.Path.Unstable.Management.Cluster.DestroyReadiness {
    public func get() async throws(E2B.Failure) { try await self.contract.unstable.management.clusters.destroyReadiness.get(clusterId: self.clusterId) }
}
