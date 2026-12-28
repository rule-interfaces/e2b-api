public import E2B_Types
public import HTTP
public import HTTP_Router_Reply

extension E2B.Path {
    public struct Sandbox: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path {
    public func sandbox(_ sandboxId: String) -> E2B.Path.Sandbox { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Sandbox {
    public func get() async throws(E2B.Failure) -> E2B.SandboxDetail { try await self.contract.sandboxes.get(sandboxId: self.sandboxId) }

    public func delete() async throws(E2B.Failure) { try await self.contract.sandboxes.delete(sandboxId: self.sandboxId) }

    public func pause(memory: Bool? = nil, requireHealthyGuest: Bool? = nil) async throws(E2B.Failure) {
        try await self.contract.sandboxes.pause(sandboxId: self.sandboxId, E2BContracts.API.Sandboxes.Request.Pause(memory: memory, requireHealthyGuest: requireHealthyGuest))
    }

    public func resume(timeout: Int32? = nil, cpuCount: Int32? = nil, memoryMb: Int32? = nil, autoPause: Bool? = nil, memory: Bool? = nil) async throws(E2B.Failure) -> E2B.Sandbox {
        try await self.contract.sandboxes.resume(
            sandboxId: self.sandboxId,
            E2BContracts.API.Sandboxes.Request.Resume(timeout: timeout, cpuCount: cpuCount, memoryMb: memoryMb, autoPause: autoPause, memory: memory)
        )
    }

    public func fork(_ headers: E2BContracts.API.Sandboxes.Request.ForkHeaders, _ request: E2BContracts.API.Sandboxes.Request.Fork) async throws(E2B.Failure) -> [E2B.SandboxForkResult] {
        try await self.contract.sandboxes.fork(sandboxId: self.sandboxId, headers, request)
    }

    public func connect(timeout: Int32, memory: Bool? = nil) async throws(E2B.Failure) -> E2B.Sandbox {
        try await self.contract.sandboxes.connect(sandboxId: self.sandboxId, E2BContracts.API.Sandboxes.Request.Connect(timeout: timeout, memory: memory)).body
    }

    public func timeout(timeout: Int32) async throws(E2B.Failure) {
        try await self.contract.sandboxes.timeout(sandboxId: self.sandboxId, E2BContracts.API.Sandboxes.Request.Timeout(timeout: timeout))
    }

    public func refresh(duration: Int64? = nil) async throws(E2B.Failure) {
        try await self.contract.sandboxes.refresh(sandboxId: self.sandboxId, E2BContracts.API.Sandboxes.Request.Refresh(duration: duration))
    }

    public func snapshots(_ headers: E2BContracts.API.Sandboxes.Request.SnapshotsHeaders, _ request: E2BContracts.API.Sandboxes.Request.Snapshots) async throws(E2B.Failure) -> E2B.SnapshotInfo {
        try await self.contract.sandboxes.snapshots(sandboxId: self.sandboxId, headers, request)
    }

    public func connectReply(timeout: Int32, memory: Bool? = nil) async throws(E2B.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, E2B.Sandbox> {
        try await self.contract.sandboxes.connect(sandboxId: self.sandboxId, E2BContracts.API.Sandboxes.Request.Connect(timeout: timeout, memory: memory))
    }
}
