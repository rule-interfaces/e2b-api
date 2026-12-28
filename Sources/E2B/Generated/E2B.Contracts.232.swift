public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Cluster.Rig {
    public struct Instances: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let rigId: String
    }
}

extension E2B.Path.Cluster.Rig {
    public var instances: E2B.Path.Cluster.Rig.Instances { .init(contract: contract, clusterId: clusterId, rigId: rigId) }
}

extension E2B.Path.Cluster.Rig.Instances {
    public func list() async throws(E2B.Failure) -> [E2B.RigInstance] { try await self.contract.clusters.rigs.instances.list(clusterId: self.clusterId, rigId: self.rigId) }
}
