public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Unstable.Management.Cluster {
    public struct Registration: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Unstable.Management.Cluster {
    public var registration: E2B.Path.Unstable.Management.Cluster.Registration { .init(contract: contract, clusterId: clusterId) }
}

extension E2B.Path.Unstable.Management.Cluster.Registration {
    public func delete() async throws(E2B.Failure) { try await self.contract.unstable.management.clusters.registration.delete(clusterId: self.clusterId) }
}
