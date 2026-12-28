public import E2B_Types
public import HTTP
public import HTTP_Router_Reply

extension E2B.Path.V2 {
    public struct Sandbox: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.V2 {
    public func sandbox(_ sandboxId: String) -> E2B.Path.V2.Sandbox { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.V2.Sandbox {
    public func connect(timeout: Int32? = nil, memory: Bool? = nil, memoryMb: Int32? = nil, cpuCount: Int32? = nil) async throws(E2B.Failure) -> E2B.Sandbox {
        try await self.contract.v2.sandboxes.connect(
            sandboxId: self.sandboxId,
            E2BContracts.API.V2.Sandboxes.Request.Connect(timeout: timeout, memory: memory, memoryMb: memoryMb, cpuCount: cpuCount)
        ).body
    }

    public func connectReply(
        timeout: Int32? = nil,
        memory: Bool? = nil,
        memoryMb: Int32? = nil,
        cpuCount: Int32? = nil
    ) async throws(E2B.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, E2B.Sandbox> {
        try await self.contract.v2.sandboxes.connect(sandboxId: self.sandboxId, E2BContracts.API.V2.Sandboxes.Request.Connect(timeout: timeout, memory: memory, memoryMb: memoryMb, cpuCount: cpuCount))
    }
}
