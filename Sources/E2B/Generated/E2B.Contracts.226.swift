public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path {
    public struct Cluster: Sendable {
        package let contract: E2BContracts.API
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension E2B.Path {
    public func cluster(_ clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> E2B.Path.Cluster { .init(contract: contract, clusterId: clusterId) }
}
