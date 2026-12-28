public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management {
    public struct Cluster: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management {
    public func cluster(_ clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> E2B.Path.Unstable.Management.Cluster { .init(contract: contract, clusterId: clusterId) }
}

extension E2B.Path.Unstable.Management.Cluster {
    public func delete() async throws(E2B.Failure) { try await self.contract.unstable.management.clusters.delete(clusterId: self.clusterId) }
}
