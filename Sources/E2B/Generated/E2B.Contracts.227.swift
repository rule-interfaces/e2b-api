public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Cluster {
    public struct Rigs: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Cluster {
    public var rigs: E2B.Path.Cluster.Rigs { .init(contract: contract, clusterId: clusterId) }
}

extension E2B.Path.Cluster.Rigs {
    public func list() async throws(E2B.Failure) -> [E2B.Rig] { try await self.contract.clusters.rigs.list(clusterId: self.clusterId) }
}
