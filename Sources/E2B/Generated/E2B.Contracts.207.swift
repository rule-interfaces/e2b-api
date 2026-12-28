public import E2B_Types

extension E2B.Path.Sandbox {
    public struct Network: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Sandbox {
    public var network: E2B.Path.Sandbox.Network { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Sandbox.Network {
    public func replace(
        allowOut: [String]? = nil,
        denyOut: [String]? = nil,
        dnsServers: [String]? = nil,
        egressProxy: E2BContracts.API.Sandboxes.Network.Request.Replace.EgressProxy? = nil,
        rules: [String: [E2B.SandboxNetworkRule]]? = nil,
        allowInternetAccess: Bool? = nil
    ) async throws(E2B.Failure) {
        try await self.contract.sandboxes.network.replace(
            sandboxId: self.sandboxId,
            E2BContracts.API.Sandboxes.Network.Request.Replace(
                allowOut: allowOut,
                denyOut: denyOut,
                dnsServers: dnsServers,
                egressProxy: egressProxy,
                rules: rules,
                allowInternetAccess: allowInternetAccess
            )
        )
    }
}
