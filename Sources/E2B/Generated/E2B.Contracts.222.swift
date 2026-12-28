public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path.Node {
    public struct Sandboxes: Sendable {
        package let contract: E2BContracts.API
        package let nodeId: String
    }
}

extension E2B.Path.Node {
    public var sandboxes: E2B.Path.Node.Sandboxes { .init(contract: contract, nodeId: nodeId) }
}

extension E2B.Path.Node.Sandboxes {
    public func get(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(E2B.Failure) -> E2B.NodeSandboxes {
        try await self.contract.nodes.sandboxes.get(nodeId: self.nodeId, E2BContracts.API.Nodes.Sandboxes.Request.GetQuery(clusterId: clusterId))
    }
}
