public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Cluster {
    public struct Rig: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let rigId: String
    }
}

extension E2B.Path.Cluster {
    public func rig(_ rigId: String) -> E2B.Path.Cluster.Rig { .init(contract: contract, clusterId: clusterId, rigId: rigId) }
}
