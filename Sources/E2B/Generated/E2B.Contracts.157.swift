public import E2B_Types
public import JSON

extension E2B.Path {
    public struct Sandboxes: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path {
    public var sandboxes: E2B.Path.Sandboxes { .init(contract: contract) }
}

extension E2B.Path.Sandboxes {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(metadata: String? = nil) async throws(E2B.Failure) -> [E2B.ListedSandbox] {
        try await self.contract.sandboxes.list(E2BContracts.API.Sandboxes.Request.ListQuery(metadata: metadata))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        templateId: String,
        timeout: Int32? = nil,
        cpuCount: Int32? = nil,
        memoryMb: Int32? = nil,
        autoPause: Bool? = nil,
        autoPauseMemory: Bool? = nil,
        autoResume: E2B.SandboxAutoResumeConfig? = nil,
        secure: Bool? = nil,
        allowInternetAccess: Bool? = nil,
        network: E2B.SandboxNetworkConfig? = nil,
        metadata: JSON? = nil,
        envVars: JSON? = nil,
        mcp: JSON? = nil,
        iam: E2B.SandboxIam? = nil,
        volumeMounts: [E2B.SandboxVolumeMount]? = nil
    ) async throws(E2B.Failure) -> E2B.Sandbox {
        try await self.contract.sandboxes.create(
            E2BContracts.API.Sandboxes.Request.Create(
                templateId: templateId,
                timeout: timeout,
                cpuCount: cpuCount,
                memoryMb: memoryMb,
                autoPause: autoPause,
                autoPauseMemory: autoPauseMemory,
                autoResume: autoResume,
                secure: secure,
                allowInternetAccess: allowInternetAccess,
                network: network,
                metadata: metadata,
                envVars: envVars,
                mcp: mcp,
                iam: iam,
                volumeMounts: volumeMounts
            )
        )
    }
}
