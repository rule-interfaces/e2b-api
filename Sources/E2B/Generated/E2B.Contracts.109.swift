public import E2B_Types

extension E2B.Path.Unstable {
    public struct Builds: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable {
    public var builds: E2B.Path.Unstable.Builds { .init(contract: contract) }
}

extension E2B.Path.Unstable.Builds {
    public func list(
        buildIdOrTemplate: String? = nil,
        statuses: E2B.Joined<E2BContracts.API.Unstable.Builds.Request.ListQuery.Statuses>? = nil,
        limit: Int32? = nil,
        cursor: String? = nil
    ) async throws(E2B.Failure) -> E2B.BuildsListResponse {
        try await self.contract.unstable.builds.list(E2BContracts.API.Unstable.Builds.Request.ListQuery(buildIdOrTemplate: buildIdOrTemplate, statuses: statuses, limit: limit, cursor: cursor))
    }
}
