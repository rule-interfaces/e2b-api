public import E2B_Types

extension E2B.Path.Admin.Sandboxes {
    public struct RunningCounts: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Admin.Sandboxes {
    public var runningCounts: E2B.Path.Admin.Sandboxes.RunningCounts { .init(contract: contract) }
}

extension E2B.Path.Admin.Sandboxes.RunningCounts {
    public func get() async throws(E2B.Failure) -> [String: Int64] { try await self.contract.admin.sandboxes.runningCounts.get() }
}
