public import Coder
public import E2B_Types
public import IETF_RFC_3339
public import IETF_RFC_9562

extension E2B.Path.Unstable.Admin.Teams {
    public struct Query: Sendable {
        package let contract: E2BContracts.API
    }
}

extension E2B.Path.Unstable.Admin.Teams {
    public var query: E2B.Path.Unstable.Admin.Teams.Query { .init(contract: contract) }
}

extension E2B.Path.Unstable.Admin.Teams.Query {
    public func create(
        projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        search: String? = nil,
        hideBanned: Bool? = nil,
        hideBlocked: Bool? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortBy: E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortBy? = nil,
        sortOrder: E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create.SortOrder? = nil,
        limit: Int32? = nil,
        offset: Int32? = nil
    ) async throws(E2B.Failure) -> E2B.AdminTeamList {
        try await self.contract.unstable.admin.teams.query.create(
            E2BContracts.API.Unstable.Admin.Teams.Query.Request.Create(
                projectIds: projectIds,
                search: search,
                hideBanned: hideBanned,
                hideBlocked: hideBlocked,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                sortBy: sortBy,
                sortOrder: sortOrder,
                limit: limit,
                offset: offset
            )
        )
    }
}
