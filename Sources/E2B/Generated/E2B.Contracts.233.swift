public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Cluster.Rig {
    public struct Errors: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let rigId: String
    }
}

extension E2B.Path.Cluster.Rig {
    public var errors: E2B.Path.Cluster.Rig.Errors { .init(contract: contract, clusterId: clusterId, rigId: rigId) }
}

extension E2B.Path.Cluster.Rig.Errors {
    public func list(limit: Int32? = nil) async throws(E2B.Failure) -> [E2B.RigError] {
        try await self.contract.clusters.rigs.errors.list(clusterId: self.clusterId, rigId: self.rigId, E2BContracts.API.Clusters.Rigs.Errors.Request.ListQuery(limit: limit))
    }
}
