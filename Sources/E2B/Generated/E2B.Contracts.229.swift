public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Cluster.Rigs {
    public struct Instance: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let instanceId: String
    }
}

extension E2B.Path.Cluster.Rigs {
    public func instance(_ instanceId: String) -> E2B.Path.Cluster.Rigs.Instance { .init(contract: contract, clusterId: clusterId, instanceId: instanceId) }
}

extension E2B.Path.Cluster.Rigs.Instance {
    public func delete(decrementDesired: Bool) async throws(E2B.Failure) {
        try await self.contract.clusters.rigs.instances.delete(
            clusterId: self.clusterId,
            instanceId: self.instanceId,
            E2BContracts.API.Clusters.Rigs.Instances.Request.DeleteQuery(decrementDesired: decrementDesired)
        )
    }
}
