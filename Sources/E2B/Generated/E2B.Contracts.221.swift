public import Coder
public import E2B_Types
public import IETF_RFC_9562

extension E2B.Path {
    public struct Node: Sendable {
        package let contract: E2BContracts.API
        package let nodeId: String
    }
}

extension E2B.Path {
    public func node(_ nodeId: String) -> E2B.Path.Node { .init(contract: contract, nodeId: nodeId) }
}

extension E2B.Path.Node {
    public func get(clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(E2B.Failure) -> E2B.NodeDetail {
        try await self.contract.nodes.get(nodeId: self.nodeId, E2BContracts.API.Nodes.Request.GetQuery(clusterId: clusterId))
    }

    public func update(
        status: E2BContracts.API.Nodes.Request.Update.Status,
        clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        owner: String? = nil,
        force: Bool? = nil
    ) async throws(E2B.Failure) {
        try await self.contract.nodes.update(nodeId: self.nodeId, E2BContracts.API.Nodes.Request.Update(status: status, clusterId: clusterId, owner: owner, force: force))
    }
}
