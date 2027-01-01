public import Coder
public import E2B_Types
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import JSON

extension E2B.Path.V2 {
    public struct Sandboxes: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.V2 {
    public var sandboxes: E2B.Path.V2.Sandboxes { .init(contract: contract) }
}

extension E2B.Path.V2.Sandboxes {
    public func list(
        metadata: String? = nil,
        state: E2B.Joined<E2BContracts.API.V2.Sandboxes.Request.ListQuery.State>? = nil,
        order: E2BContracts.API.V2.Sandboxes.Request.ListQuery.Order? = nil,
        startedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        template: String? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil
    ) async throws(E2B.Failure) -> [E2B.ListedSandbox] {
        try await self.contract.v2.sandboxes.list(
            E2BContracts.API.V2.Sandboxes.Request.ListQuery(metadata: metadata, state: state, order: order, startedAfter: startedAfter, template: template, nextToken: nextToken, limit: limit)
        ).body
    }

    public func create(
        templateId: String,
        timeout: Int32? = nil,
        cpuCount: Int32? = nil,
        memoryMb: Int32? = nil,
        autoPause: Bool? = nil,
        autoPauseMemory: Bool? = nil,
        autoResume: E2B.SandboxAutoResumeConfig? = nil,
        pausedRetentionSeconds: Int64? = nil,
        allowInternetAccess: Bool? = nil,
        network: E2B.SandboxNetworkConfig? = nil,
        metadata: JSON? = nil,
        envVars: JSON? = nil,
        mcp: JSON? = nil,
        iam: E2B.SandboxIam? = nil,
        volumeMounts: [E2B.SandboxVolumeMount]? = nil,
        idempotencyKey: String? = nil
    ) async throws(E2B.Failure) -> E2B.Sandbox {
        try await self.contract.v2.sandboxes.create(
            E2BContracts.API.V2.Sandboxes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            E2BContracts.API.V2.Sandboxes.Request.Create(
                templateId: templateId,
                timeout: timeout,
                cpuCount: cpuCount,
                memoryMb: memoryMb,
                autoPause: autoPause,
                autoPauseMemory: autoPauseMemory,
                autoResume: autoResume,
                pausedRetentionSeconds: pausedRetentionSeconds,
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

    public func listReply(
        metadata: String? = nil,
        state: E2B.Joined<E2BContracts.API.V2.Sandboxes.Request.ListQuery.State>? = nil,
        order: E2BContracts.API.V2.Sandboxes.Request.ListQuery.Order? = nil,
        startedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        template: String? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil
    ) async throws(E2B.Failure) -> HTTP.Reply.Message<E2BContracts.API.V2.Sandboxes.Reply.ListHeaders, [E2B.ListedSandbox]> {
        try await self.contract.v2.sandboxes.list(
            E2BContracts.API.V2.Sandboxes.Request.ListQuery(metadata: metadata, state: state, order: order, startedAfter: startedAfter, template: template, nextToken: nextToken, limit: limit)
        )
    }
}
