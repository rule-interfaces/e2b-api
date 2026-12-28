public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Cluster.Rigs {
    public struct Instances: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path.Cluster.Rigs {
    public var instances: E2B.Path.Cluster.Rigs.Instances { .init(contract: contract, clusterId: clusterId) }
}
