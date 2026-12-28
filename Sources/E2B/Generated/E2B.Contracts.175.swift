public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path {
    public struct Nodes: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var nodes: E2B.Path.Nodes { .init(contract: contract) }
}

extension E2B.Path.Nodes {
    public func list(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(E2B.Failure) -> [E2B.Node] {
        try await self.contract.nodes.list(E2BContracts.API.Nodes.Request.ListQuery(clusterId: clusterId))
    }
}
