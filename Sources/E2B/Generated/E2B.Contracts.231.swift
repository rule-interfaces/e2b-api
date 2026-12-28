public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Cluster.Rig {
    public struct Capacity: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let rigId: String
    }
}

extension E2B.Path.Cluster.Rig {
    public var capacity: E2B.Path.Cluster.Rig.Capacity { .init(contract: contract, clusterId: clusterId, rigId: rigId) }
}

extension E2B.Path.Cluster.Rig.Capacity {
    public func replace(desired: Int32) async throws(E2B.Failure) {
        try await self.contract.clusters.rigs.capacity.replace(clusterId: self.clusterId, rigId: self.rigId, E2BContracts.API.Clusters.Rigs.Capacity.Request.Replace(desired: desired))
    }
}
