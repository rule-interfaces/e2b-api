public import E2B_Types

extension E2B.Path.Unstable.Admin.Sandbox {
    public struct Builds: Sendable {
        package let contract: E2BContracts.API
        package let sandboxId: String
    }
}

extension E2B.Path.Unstable.Admin.Sandbox {
    public var builds: E2B.Path.Unstable.Admin.Sandbox.Builds { .init(contract: contract, sandboxId: sandboxId) }
}

extension E2B.Path.Unstable.Admin.Sandbox.Builds {
    public func list(
        statusGroup: E2B.Joined<E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.StatusGroup>? = nil,
        tag: String? = nil,
        order: E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery.Order? = nil,
        limit: Int32? = nil,
        offset: Int32? = nil
    ) async throws(E2B.Failure) -> E2B.AdminSandboxBuildList {
        try await self.contract.unstable.admin.sandboxes.builds.list(
            sandboxId: self.sandboxId,
            E2BContracts.API.Unstable.Admin.Sandboxes.Builds.Request.ListQuery(statusGroup: statusGroup, tag: tag, order: order, limit: limit, offset: offset)
        )
    }
}
